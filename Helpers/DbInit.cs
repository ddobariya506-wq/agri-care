using System;
using System.Data.SqlClient;

namespace WebApplication2
{
    // Creates the database, tables and sample data automatically on first run.
    public static class DbInit
    {
        private static bool _initialized = false;
        private static readonly object _lock = new object();

        public static void Run()
        {
            if (_initialized) return;

            lock (_lock)
            {
                if (_initialized) return;

                var csb = new SqlConnectionStringBuilder(Db.ConnStr);
                string dbName = csb.InitialCatalog;
                if (!string.IsNullOrEmpty(dbName) && string.IsNullOrEmpty(csb.AttachDBFilename))
                {
                    csb.InitialCatalog = "master";
                    using (var con = new SqlConnection(csb.ConnectionString))
                    using (var cmd = new SqlCommand("IF DB_ID(@n) IS NULL EXEC('CREATE DATABASE ' + QUOTENAME(@n))", con))
                    {
                        cmd.Parameters.AddWithValue("@n", dbName);
                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                foreach (string sql in Tables) Db.Exec(sql);

                try
                {
                    if (Db.Count("Crops") == 0)
                    {
                        foreach (string sql in Seed)
                        {
                            try { Db.Exec(sql); } catch { }
                        }
                    }
                }
                catch { }

                if (Convert.ToInt32(Db.Scalar("SELECT COUNT(*) FROM Users WHERE Role='Admin'")) == 0)
                    Db.Exec("INSERT INTO Users(FullName,Email,PasswordHash,Role,Status) VALUES(N'Administrator','admin@farmer.com',@h,'Admin','Active')",
                        Db.P("@h", Auth.Hash("Admin@123")));

                _initialized = true;
            }
        }

        static readonly string[] Tables = new string[]
        {
            "IF OBJECT_ID('dbo.Users') IS NULL CREATE TABLE dbo.Users(Id INT IDENTITY PRIMARY KEY, FullName NVARCHAR(100) NOT NULL, Email NVARCHAR(150) NOT NULL UNIQUE, Phone NVARCHAR(20) NULL, Village NVARCHAR(100) NULL, Soil NVARCHAR(50) NULL, PasswordHash NVARCHAR(200) NOT NULL, Role NVARCHAR(20) NOT NULL DEFAULT 'User', CreatedAt DATETIME NOT NULL DEFAULT GETDATE())",
            "IF OBJECT_ID('dbo.Crops') IS NULL CREATE TABLE dbo.Crops(Id INT IDENTITY PRIMARY KEY, Name NVARCHAR(100) NOT NULL, Season NVARCHAR(50), Soil NVARCHAR(100), Water NVARCHAR(50), Duration NVARCHAR(50), Description NVARCHAR(MAX), Tips NVARCHAR(MAX))",
            "IF OBJECT_ID('dbo.Diseases') IS NULL CREATE TABLE dbo.Diseases(Id INT IDENTITY PRIMARY KEY, Name NVARCHAR(100) NOT NULL, Crop NVARCHAR(100), Symptoms NVARCHAR(MAX), Treatment NVARCHAR(MAX))",
            "IF OBJECT_ID('dbo.Fertilizers') IS NULL CREATE TABLE dbo.Fertilizers(Id INT IDENTITY PRIMARY KEY, Name NVARCHAR(100) NOT NULL, Type NVARCHAR(50), UsedFor NVARCHAR(200), DosePerAcreKg INT NOT NULL DEFAULT 0, Description NVARCHAR(MAX))",
            "IF OBJECT_ID('dbo.Seasons') IS NULL CREATE TABLE dbo.Seasons(Id INT IDENTITY PRIMARY KEY, Name NVARCHAR(50) NOT NULL, Months NVARCHAR(100), Description NVARCHAR(MAX))",
            "IF OBJECT_ID('dbo.Soils') IS NULL CREATE TABLE dbo.Soils(Id INT IDENTITY PRIMARY KEY, Name NVARCHAR(50) NOT NULL, Description NVARCHAR(MAX), SuitableCrops NVARCHAR(300), Tips NVARCHAR(MAX))",
            "IF OBJECT_ID('dbo.FarmingTips') IS NULL CREATE TABLE dbo.FarmingTips(Id INT IDENTITY PRIMARY KEY, Title NVARCHAR(150) NOT NULL, Category NVARCHAR(50), Content NVARCHAR(MAX), CreatedAt DATETIME NOT NULL DEFAULT GETDATE())",
            "IF OBJECT_ID('dbo.Gallery') IS NULL CREATE TABLE dbo.Gallery(Id INT IDENTITY PRIMARY KEY, Title NVARCHAR(150), ImageUrl NVARCHAR(300) NOT NULL, CreatedAt DATETIME NOT NULL DEFAULT GETDATE())",
            "IF OBJECT_ID('dbo.ContactMessages') IS NULL CREATE TABLE dbo.ContactMessages(Id INT IDENTITY PRIMARY KEY, Name NVARCHAR(100) NOT NULL, Email NVARCHAR(150), Message NVARCHAR(MAX) NOT NULL, CreatedAt DATETIME NOT NULL DEFAULT GETDATE())",
            "IF COL_LENGTH('dbo.Users','Id') IS NULL BEGIN DECLARE @idCol SYSNAME; SELECT TOP 1 @idCol = name FROM sys.columns WHERE object_id = OBJECT_ID('dbo.Users') AND is_identity = 1; IF @idCol IS NOT NULL BEGIN DECLARE @oldName NVARCHAR(300) = N'dbo.Users.' + @idCol; EXEC sp_rename @oldName, 'Id', 'COLUMN'; END ELSE ALTER TABLE dbo.Users ADD Id INT IDENTITY(1,1); END",
            "IF COL_LENGTH('dbo.Users','Phone') IS NULL ALTER TABLE dbo.Users ADD Phone NVARCHAR(20) NULL",
            "IF COL_LENGTH('dbo.Users','Village') IS NULL ALTER TABLE dbo.Users ADD Village NVARCHAR(100) NULL",
            "IF COL_LENGTH('dbo.Users','Soil') IS NULL ALTER TABLE dbo.Users ADD Soil NVARCHAR(50) NULL",
            "IF COL_LENGTH('dbo.Users','District') IS NULL ALTER TABLE dbo.Users ADD District NVARCHAR(100) NULL",
            "IF COL_LENGTH('dbo.Users','State') IS NULL ALTER TABLE dbo.Users ADD State NVARCHAR(100) NULL",
            "IF COL_LENGTH('dbo.Users','LandArea') IS NULL ALTER TABLE dbo.Users ADD LandArea NVARCHAR(50) NULL",
            "IF COL_LENGTH('dbo.Users','MainCrops') IS NULL ALTER TABLE dbo.Users ADD MainCrops NVARCHAR(200) NULL",
            "IF COL_LENGTH('dbo.Users','Status') IS NULL ALTER TABLE dbo.Users ADD Status NVARCHAR(20) NOT NULL DEFAULT 'Active'",
            "IF COL_LENGTH('dbo.Crops','Name') IS NULL ALTER TABLE dbo.Crops ADD Name NVARCHAR(100) NULL",
            "IF COL_LENGTH('dbo.Crops','Season') IS NULL ALTER TABLE dbo.Crops ADD Season NVARCHAR(50) NULL",
            "IF COL_LENGTH('dbo.Crops','Soil') IS NULL ALTER TABLE dbo.Crops ADD Soil NVARCHAR(100) NULL",
            "IF COL_LENGTH('dbo.Crops','Water') IS NULL ALTER TABLE dbo.Crops ADD Water NVARCHAR(50) NULL",
            "IF COL_LENGTH('dbo.Crops','Duration') IS NULL ALTER TABLE dbo.Crops ADD Duration NVARCHAR(50) NULL",
            "IF COL_LENGTH('dbo.Crops','Description') IS NULL ALTER TABLE dbo.Crops ADD Description NVARCHAR(MAX) NULL",
            "IF COL_LENGTH('dbo.Crops','Tips') IS NULL ALTER TABLE dbo.Crops ADD Tips NVARCHAR(MAX) NULL",
            "IF COL_LENGTH('dbo.Crops','ImageUrl') IS NULL ALTER TABLE dbo.Crops ADD ImageUrl NVARCHAR(300) NULL",
            "IF COL_LENGTH('dbo.Crops','Id') IS NULL AND COL_LENGTH('dbo.Crops','CropID') IS NOT NULL EXEC sp_rename 'dbo.Crops.CropID', 'Id', 'COLUMN'",
            "IF COL_LENGTH('dbo.Crops','CropName') IS NOT NULL BEGIN ALTER TABLE dbo.Crops ALTER COLUMN CropName NVARCHAR(100) NULL; UPDATE dbo.Crops SET Name = CropName WHERE Name IS NULL; END",
            "IF COL_LENGTH('dbo.Crops','SoilType') IS NOT NULL BEGIN ALTER TABLE dbo.Crops ALTER COLUMN SoilType NVARCHAR(100) NULL; UPDATE dbo.Crops SET Soil = SoilType WHERE Soil IS NULL; END",

            "IF COL_LENGTH('dbo.Diseases','Id') IS NULL AND COL_LENGTH('dbo.Diseases','DiseaseID') IS NOT NULL EXEC sp_rename 'dbo.Diseases.DiseaseID', 'Id', 'COLUMN'",
            "IF COL_LENGTH('dbo.Diseases','Name') IS NULL ALTER TABLE dbo.Diseases ADD Name NVARCHAR(100) NULL",
            "IF COL_LENGTH('dbo.Diseases','Crop') IS NULL ALTER TABLE dbo.Diseases ADD Crop NVARCHAR(100) NULL",
            "IF COL_LENGTH('dbo.Diseases','Category') IS NULL ALTER TABLE dbo.Diseases ADD Category NVARCHAR(50) NULL",
            "IF COL_LENGTH('dbo.Diseases','ImageUrl') IS NULL ALTER TABLE dbo.Diseases ADD ImageUrl NVARCHAR(300) NULL",
            "IF COL_LENGTH('dbo.Diseases','DiseaseName') IS NOT NULL BEGIN ALTER TABLE dbo.Diseases ALTER COLUMN DiseaseName NVARCHAR(100) NULL; UPDATE dbo.Diseases SET Name = DiseaseName WHERE Name IS NULL; END",
            "IF COL_LENGTH('dbo.Diseases','AffectedCrops') IS NOT NULL EXEC('UPDATE dbo.Diseases SET Crop = AffectedCrops WHERE Crop IS NULL')",
            "IF COL_LENGTH('dbo.Diseases','Category') IS NOT NULL ALTER TABLE dbo.Diseases ALTER COLUMN Category NVARCHAR(50) NULL",

            "IF COL_LENGTH('dbo.Fertilizers','Id') IS NULL AND COL_LENGTH('dbo.Fertilizers','FertilizerID') IS NOT NULL EXEC sp_rename 'dbo.Fertilizers.FertilizerID', 'Id', 'COLUMN'",
            "IF COL_LENGTH('dbo.Fertilizers','Type') IS NULL ALTER TABLE dbo.Fertilizers ADD Type NVARCHAR(50) NULL",
            "IF COL_LENGTH('dbo.Fertilizers','UsedFor') IS NULL ALTER TABLE dbo.Fertilizers ADD UsedFor NVARCHAR(200) NULL",
            "IF COL_LENGTH('dbo.Fertilizers','DosePerAcreKg') IS NULL ALTER TABLE dbo.Fertilizers ADD DosePerAcreKg INT NOT NULL DEFAULT 0",
            "IF COL_LENGTH('dbo.Fertilizers','ImageUrl') IS NULL ALTER TABLE dbo.Fertilizers ADD ImageUrl NVARCHAR(300) NULL",
            "IF COL_LENGTH('dbo.Fertilizers','CategoryTag') IS NOT NULL BEGIN ALTER TABLE dbo.Fertilizers ALTER COLUMN CategoryTag NVARCHAR(100) NULL; UPDATE dbo.Fertilizers SET Type = CategoryTag WHERE Type IS NULL; END",
            "IF COL_LENGTH('dbo.Fertilizers','ApplicationMethod') IS NOT NULL EXEC('UPDATE dbo.Fertilizers SET UsedFor = ApplicationMethod WHERE UsedFor IS NULL')",

            "IF COL_LENGTH('dbo.FarmingTips','Id') IS NULL AND COL_LENGTH('dbo.FarmingTips','TipID') IS NOT NULL EXEC sp_rename 'dbo.FarmingTips.TipID', 'Id', 'COLUMN'",
            "IF COL_LENGTH('dbo.FarmingTips','Content') IS NULL ALTER TABLE dbo.FarmingTips ADD Content NVARCHAR(MAX) NULL",
            "IF COL_LENGTH('dbo.FarmingTips','Description') IS NOT NULL BEGIN ALTER TABLE dbo.FarmingTips ALTER COLUMN Description NVARCHAR(MAX) NULL; UPDATE dbo.FarmingTips SET Content = Description WHERE Content IS NULL; END",
            "IF COL_LENGTH('dbo.FarmingTips','Season') IS NOT NULL ALTER TABLE dbo.FarmingTips ALTER COLUMN Season NVARCHAR(50) NULL",
            "IF COL_LENGTH('dbo.FarmingTips','Author') IS NOT NULL ALTER TABLE dbo.FarmingTips ALTER COLUMN Author NVARCHAR(100) NULL",
            "IF COL_LENGTH('dbo.FarmingTips','Status') IS NOT NULL ALTER TABLE dbo.FarmingTips ALTER COLUMN Status NVARCHAR(50) NULL",

            "IF COL_LENGTH('dbo.Gallery','Category') IS NULL ALTER TABLE dbo.Gallery ADD Category NVARCHAR(100) NULL",
            "IF COL_LENGTH('dbo.Gallery','Status') IS NULL ALTER TABLE dbo.Gallery ADD Status NVARCHAR(30) NOT NULL DEFAULT 'Published'",
            "IF COL_LENGTH('dbo.ContactMessages','Status') IS NULL ALTER TABLE dbo.ContactMessages ADD Status NVARCHAR(30) NOT NULL DEFAULT 'Pending'",
            "IF COL_LENGTH('dbo.ContactMessages','AdminReply') IS NULL ALTER TABLE dbo.ContactMessages ADD AdminReply NVARCHAR(MAX) NULL",
            "IF OBJECT_ID('dbo.FarmerRequests') IS NULL CREATE TABLE dbo.FarmerRequests(Id INT IDENTITY PRIMARY KEY, UserId INT NOT NULL, UserName NVARCHAR(100) NOT NULL, UserEmail NVARCHAR(150), RequestType NVARCHAR(50) NOT NULL, Subject NVARCHAR(150) NOT NULL, Message NVARCHAR(MAX) NOT NULL, Status NVARCHAR(30) NOT NULL DEFAULT 'Pending', AdminReply NVARCHAR(MAX) NULL, CreatedAt DATETIME NOT NULL DEFAULT GETDATE())"
        };

        static readonly string[] Seed = new string[]
        {
            "INSERT INTO Crops(Name,Season,Soil,Water,Duration,Description,Tips) VALUES (N'Cotton',N'Kharif',N'Black soil',N'Moderate',N'150-180 days',N'Cotton is the main cash crop of Gujarat and grows best in warm weather.',N'Sow after the first good rain, keep 90 cm row spacing and watch for pink bollworm.')",
            "INSERT INTO Crops(Name,Season,Soil,Water,Duration,Description,Tips) VALUES (N'Rice',N'Kharif',N'Alluvial / clayey soil',N'High',N'120-150 days',N'Rice needs standing water and a warm, humid climate.',N'Use certified seed, transplant 20-25 day old seedlings and keep 2-5 cm water in the field.')",
            "INSERT INTO Crops(Name,Season,Soil,Water,Duration,Description,Tips) VALUES (N'Wheat',N'Rabi',N'Loamy / alluvial soil',N'Moderate',N'110-130 days',N'Wheat is the main Rabi cereal and likes cool weather during growth.',N'Sow in November, give the first irrigation 21 days after sowing at crown root stage.')",
            "INSERT INTO Crops(Name,Season,Soil,Water,Duration,Description,Tips) VALUES (N'Groundnut',N'Kharif',N'Sandy loam',N'Low to moderate',N'100-120 days',N'Groundnut is a major oilseed crop of Saurashtra.',N'Apply gypsum at flowering for good pod filling.')",
            "INSERT INTO Crops(Name,Season,Soil,Water,Duration,Description,Tips) VALUES (N'Mustard',N'Rabi',N'Sandy loam / loam',N'Low',N'110-140 days',N'Mustard is a hardy Rabi oilseed that needs little water.',N'Thin plants to 10-15 cm apart 20 days after sowing.')",
            "INSERT INTO Crops(Name,Season,Soil,Water,Duration,Description,Tips) VALUES (N'Watermelon',N'Zaid',N'Sandy soil',N'Moderate',N'80-100 days',N'Watermelon is a summer fruit crop grown on river beds and sandy fields.',N'Use mulch and drip irrigation to save water.')",

            "INSERT INTO Diseases(Name,Crop,Symptoms,Treatment) VALUES (N'Leaf Spot',N'Cotton',N'Small brown to black circular spots on leaves that join together and make leaves fall early.',N'Remove infected leaves, avoid overhead irrigation and spray Mancozeb 2.5 g per litre of water.')",
            "INSERT INTO Diseases(Name,Crop,Symptoms,Treatment) VALUES (N'Wilt',N'Cotton',N'Yellowing and drooping of leaves followed by drying of the whole plant.',N'Use resistant varieties, rotate crops and drench soil with Carbendazim.')",
            "INSERT INTO Diseases(Name,Crop,Symptoms,Treatment) VALUES (N'Blast',N'Rice',N'Diamond shaped spots with grey centre on leaves and neck of the panicle.',N'Avoid excess nitrogen and spray Tricyclazole as per label.')",
            "INSERT INTO Diseases(Name,Crop,Symptoms,Treatment) VALUES (N'Yellow Rust',N'Wheat',N'Yellow powdery stripes on leaves in cool and humid weather.',N'Grow resistant varieties and spray Propiconazole at first sign.')",

            "INSERT INTO Fertilizers(Name,Type,UsedFor,DosePerAcreKg,Description) VALUES (N'NPK',N'Complex',N'All crops',50,N'NPK contains Nitrogen, Phosphorus and Potassium together and gives balanced nutrition for growth, roots and fruiting.')",
            "INSERT INTO Fertilizers(Name,Type,UsedFor,DosePerAcreKg,Description) VALUES (N'Urea',N'Nitrogen',N'Cereals, cotton',45,N'Urea has 46 percent nitrogen and makes leaves green and strong. Apply in split doses.')",
            "INSERT INTO Fertilizers(Name,Type,UsedFor,DosePerAcreKg,Description) VALUES (N'DAP',N'Phosphorus',N'Basal dose for most crops',50,N'DAP gives phosphorus and some nitrogen and helps early root growth. Apply at sowing.')",
            "INSERT INTO Fertilizers(Name,Type,UsedFor,DosePerAcreKg,Description) VALUES (N'Vermicompost',N'Organic',N'All crops',400,N'Improves soil structure and water holding capacity.')",

            "INSERT INTO Seasons(Name,Months,Description) VALUES (N'Kharif',N'June - October',N'Monsoon season. Crops depend on rainfall and warm weather.')",
            "INSERT INTO Seasons(Name,Months,Description) VALUES (N'Rabi',N'November - March',N'Winter season. Crops are sown after monsoon and need cool weather.')",
            "INSERT INTO Seasons(Name,Months,Description) VALUES (N'Zaid',N'March - June',N'Short summer season between Rabi and Kharif with irrigation.')",

            "INSERT INTO Soils(Name,Description,SuitableCrops,Tips) VALUES (N'Black soil',N'Rich in clay, holds moisture for long and cracks in summer.',N'Cotton, Wheat, Groundnut, Sorghum',N'Avoid working the soil when wet and add organic matter.')",
            "INSERT INTO Soils(Name,Description,SuitableCrops,Tips) VALUES (N'Alluvial soil',N'Fertile soil carried by rivers, rich in potash.',N'Rice, Wheat, Sugarcane, Vegetables',N'Add nitrogen and phosphorus for best yield.')",
            "INSERT INTO Soils(Name,Description,SuitableCrops,Tips) VALUES (N'Red soil',N'Red because of iron, drains fast and is low in nitrogen.',N'Groundnut, Millets, Pulses',N'Add compost and use mulching to keep moisture.')",
            "INSERT INTO Soils(Name,Description,SuitableCrops,Tips) VALUES (N'Sandy soil',N'Light soil with fast drainage and low nutrients.',N'Watermelon, Mustard, Groundnut',N'Use drip irrigation and frequent light doses of fertilizer.')",

            "INSERT INTO FarmingTips(Title,Category,Content) VALUES (N'Test your soil every year',N'Soil',N'A soil test shows which nutrients are missing so you only buy the fertilizer you need.')",
            "INSERT INTO FarmingTips(Title,Category,Content) VALUES (N'Rotate your crops',N'Crops',N'Growing cereals after pulses or oilseeds reduces pests and improves soil fertility.')",
            "INSERT INTO FarmingTips(Title,Category,Content) VALUES (N'Irrigate in the early morning',N'Water',N'Early irrigation reduces evaporation loss and helps plants take up water better.')"
        };
    }
}
