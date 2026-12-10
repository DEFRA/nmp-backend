/*
Post-Deployment Script Template							
--------------------------------------------------------------------------------------
 This file contains SQL statements that will be appended to the build script.		
 Use SQLCMD syntax to include a file in the post-deployment script.			
 Example:      :r .\myfile.sql								
 Use SQLCMD syntax to reference a variable in the post-deployment script.		
 Example:      :setvar TableName MyTable						
 					
--------------------------------------------------------------------------------------
*/

    
IF NOT EXISTS (SELECT 1 FROM [dbo].[Countries])
BEGIN
    SET IDENTITY_INSERT [dbo].[Countries] ON
    INSERT INTO [Countries] (ID,Name,RB209CountryID) values(1,'England',1)
    INSERT INTO [Countries] (ID,Name,RB209CountryID) values(2,'Scotland',2)
    INSERT INTO [Countries] (ID,Name,RB209CountryID) values(3,'Wales',1)
    SET IDENTITY_INSERT [dbo].[Countries] OFF
END

GO

IF NOT EXISTS (SELECT 1 FROM [dbo].[SoilTypeSoilTextures])
BEGIN
    INSERT [dbo].[SoilTypeSoilTextures] ([SoilTypeID], [TopSoilID], [SubSoilID]) VALUES (0, 3, 2)
    INSERT [dbo].[SoilTypeSoilTextures] ([SoilTypeID], [TopSoilID], [SubSoilID]) VALUES (1, 3, 16)
    INSERT [dbo].[SoilTypeSoilTextures] ([SoilTypeID], [TopSoilID], [SubSoilID]) VALUES (2, 3, 8)
    INSERT [dbo].[SoilTypeSoilTextures] ([SoilTypeID], [TopSoilID], [SubSoilID]) VALUES (3, 9, 12)
    INSERT [dbo].[SoilTypeSoilTextures] ([SoilTypeID], [TopSoilID], [SubSoilID]) VALUES (4, 6, 6)
    INSERT [dbo].[SoilTypeSoilTextures] ([SoilTypeID], [TopSoilID], [SubSoilID]) VALUES (5, 13, 12)
    INSERT [dbo].[SoilTypeSoilTextures] ([SoilTypeID], [TopSoilID], [SubSoilID]) VALUES (6, 15, 15)
    INSERT [dbo].[SoilTypeSoilTextures] ([SoilTypeID], [TopSoilID], [SubSoilID]) VALUES (10, 2, 2)
    INSERT [dbo].[SoilTypeSoilTextures] ([SoilTypeID], [TopSoilID], [SubSoilID]) VALUES (11, 3, 17)
    INSERT [dbo].[SoilTypeSoilTextures] ([SoilTypeID], [TopSoilID], [SubSoilID]) VALUES (12, 3, 3)
    INSERT [dbo].[SoilTypeSoilTextures] ([SoilTypeID], [TopSoilID], [SubSoilID]) VALUES (13, 8, 8)
    INSERT [dbo].[SoilTypeSoilTextures] ([SoilTypeID], [TopSoilID], [SubSoilID]) VALUES (14, 13, 13)
    INSERT [dbo].[SoilTypeSoilTextures] ([SoilTypeID], [TopSoilID], [SubSoilID]) VALUES (15, 14, 14)
END
GO

IF NOT EXISTS (SELECT 1 FROM [dbo].[SNSCategories])
BEGIN
    SET IDENTITY_INSERT [dbo].[SNSCategories] ON 
    INSERT [dbo].[SNSCategories] ([ID], [Name]) VALUES (1, N'Winter cereals')
    INSERT [dbo].[SNSCategories] ([ID], [Name]) VALUES (2, N'Winter oilseed rape')
    INSERT [dbo].[SNSCategories] ([ID], [Name]) VALUES (3, N'Other arable/potatoes')
    INSERT [dbo].[SNSCategories] ([ID], [Name]) VALUES (4, N'Vegetables')
    --INSERT [dbo].[SNSCategories] ([ID], [Name]) VALUES (5, N'Fruit')
    SET IDENTITY_INSERT [dbo].[SNSCategories] OFF
END

GO

IF NOT EXISTS (SELECT 1 FROM [dbo].[CropInfoQuestions])
BEGIN
    SET IDENTITY_INSERT [dbo].[CropInfoQuestions] ON
    INSERT [dbo].[CropInfoQuestions] ([ID], [CropInfoQuestion]) VALUES (1, N'How do you plan to use the grain?')
    INSERT [dbo].[CropInfoQuestions] ([ID], [CropInfoQuestion]) VALUES (2, N'Will you harvest and remove both the seed and straw?')
    INSERT [dbo].[CropInfoQuestions] ([ID], [CropInfoQuestion]) VALUES (3, N'What type of Peas are you growing?')
    INSERT [dbo].[CropInfoQuestions] ([ID], [CropInfoQuestion]) VALUES (4, N'Will you harvest and remove both the roots and tops?')
    INSERT [dbo].[CropInfoQuestions] ([ID], [CropInfoQuestion]) VALUES (5, N'Is this the establishment year?')
    INSERT [dbo].[CropInfoQuestions] ([ID], [CropInfoQuestion]) VALUES (6, N'Select the type of cabbage')
    INSERT [dbo].[CropInfoQuestions] ([ID], [CropInfoQuestion]) VALUES (7, N'Select the type of cauliflower')
    INSERT [dbo].[CropInfoQuestions] ([ID], [CropInfoQuestion]) VALUES (8, N'What type of {0} are you sowing?')
    INSERT [dbo].[CropInfoQuestions] ([ID], [CropInfoQuestion]) VALUES (9, N'What is the orchard management?')
    INSERT [dbo].[CropInfoQuestions] ([ID], [CropInfoQuestion]) VALUES (10, N'What is the crop stage?')
    INSERT [dbo].[CropInfoQuestions] ([ID], [CropInfoQuestion]) VALUES (11, N'Select crop stage and type (for established crops)')
    INSERT [dbo].[CropInfoQuestions] ([ID], [CropInfoQuestion]) VALUES (12, N'What is the length of the growing season?')
    INSERT [dbo].[CropInfoQuestions] ([ID], [CropInfoQuestion]) VALUES (13, N'Is the crop in its first two years of establishment?')
    INSERT [dbo].[CropInfoQuestions] ([ID], [CropInfoQuestion]) VALUES (14, N'How do you plan to use the straw?')
    INSERT [dbo].[CropInfoQuestions] ([ID], [CropInfoQuestion]) VALUES (15, N'How will you harvest or use the crop?')
    INSERT [dbo].[CropInfoQuestions] ([ID], [CropInfoQuestion]) VALUES (16, N'Is the crop undersown?')
    INSERT [dbo].[CropInfoQuestions] ([ID], [CropInfoQuestion]) VALUES (17, N'Is this the establishment year or is it an established crop?')
    INSERT [dbo].[CropInfoQuestions] ([ID], [CropInfoQuestion]) VALUES (18, N'Is this the establishment year or is the crop established?')
    INSERT [dbo].[CropInfoQuestions] ([ID], [CropInfoQuestion]) VALUES (19, N'What is the crop stage or type for established crops?')
    INSERT [dbo].[CropInfoQuestions] ([ID], [CropInfoQuestion]) VALUES (20, N'What type of Beetroot are you growing?')
    INSERT [dbo].[CropInfoQuestions] ([ID], [CropInfoQuestion]) VALUES (21, N'What is the crop type and establishment stage?')
    SET IDENTITY_INSERT [dbo].[CropInfoQuestions] OFF
END

GO

IF NOT EXISTS (SELECT 1 FROM [dbo].[CropInfoQuestions] WHERE [ID]>13)
BEGIN
SET IDENTITY_INSERT [dbo].[CropInfoQuestions] ON
   INSERT [dbo].[CropInfoQuestions] ([ID], [CropInfoQuestion]) VALUES (14, N'How do you plan to use the straw?')
    INSERT [dbo].[CropInfoQuestions] ([ID], [CropInfoQuestion]) VALUES (15, N'How will you harvest or use the crop?')
    INSERT [dbo].[CropInfoQuestions] ([ID], [CropInfoQuestion]) VALUES (16, N'Is the crop undersown?')
    INSERT [dbo].[CropInfoQuestions] ([ID], [CropInfoQuestion]) VALUES (17, N'Is this the establishment year or is it an established crop?')
    INSERT [dbo].[CropInfoQuestions] ([ID], [CropInfoQuestion]) VALUES (18, N'Is this the establishment year or is the crop established?')
    INSERT [dbo].[CropInfoQuestions] ([ID], [CropInfoQuestion]) VALUES (19, N'What is the crop stage or type for established crops?')
    INSERT [dbo].[CropInfoQuestions] ([ID], [CropInfoQuestion]) VALUES (20, N'What type of Beetroot are you growing?')
    SET IDENTITY_INSERT [dbo].[CropInfoQuestions] OFF
END

IF EXISTS (SELECT 1 FROM [dbo].[CropInfoQuestions] WHERE [ID]=3 AND CropInfoQuestion='What type of peas are you growing?')
BEGIN
    UPDATE CropInfoQuestions SET CropInfoQuestion='What type of Peas are you growing?' WHERE ID=3
END

IF EXISTS (SELECT 1 FROM [dbo].[CropInfoQuestions] WHERE [ID]=20 AND CropInfoQuestion='What type of beetroot are you growing?')
BEGIN    
    UPDATE CropInfoQuestions SET CropInfoQuestion='What type of Beetroot are you growing?' WHERE ID=20
END


IF NOT EXISTS (SELECT 1 FROM [dbo].[CropInfoQuestions] WHERE [ID]=21)
BEGIN
SET IDENTITY_INSERT [dbo].[CropInfoQuestions] ON
       INSERT [dbo].[CropInfoQuestions] ([ID], [CropInfoQuestion]) VALUES (21, N'What is the crop type and establishment stage?')
    SET IDENTITY_INSERT [dbo].[CropInfoQuestions] OFF
END


IF NOT EXISTS (SELECT 1 FROM [dbo].[CropTypeLinkings])
BEGIN
   INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (0, 2, CAST(8.0 AS Decimal(18, 1)), CAST(8.0 AS Decimal(18, 1)), 0, 220, 220, 220, 1, 1, 1, 3)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (1, 2, CAST(6.5 AS Decimal(18, 1)), CAST(6.5 AS Decimal(18, 1)), 0, 180, 180, 180, 1, 1, 1, 3)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (2, 6, CAST(6.0 AS Decimal(18, 1)), CAST(7.0 AS Decimal(18, 1)), 0, 180, 180, 180, 3, 1, 1, 6)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (3, 6, CAST(5.5 AS Decimal(18, 1)), CAST(5.5 AS Decimal(18, 1)), 0, 150, 150, 150, 3, 1, 1, 6)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (4, 2, CAST(6.0 AS Decimal(18, 1)), CAST(6.0 AS Decimal(18, 1)), 0, NULL, NULL, NULL, 1, NULL, NULL, 3)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (5, 6, CAST(6.0 AS Decimal(18, 1)), CAST(5.0 AS Decimal(18, 1)), 0, NULL, NULL, NULL, 3, NULL, NULL, 6)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (6, 2, CAST(6.0 AS Decimal(18, 1)), CAST(6.5 AS Decimal(18, 1)), 0, NULL, NULL, NULL, 1, NULL, NULL, 3)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (7, 6, CAST(6.0 AS Decimal(18, 1)), CAST(6.0 AS Decimal(18, 1)), 0, NULL, NULL, NULL, 3, NULL, NULL, 6)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (8, 2, CAST(8.0 AS Decimal(18, 1)), CAST(8.0 AS Decimal(18, 1)), 0, NULL, NULL, NULL, 1, NULL, NULL, 3)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (9, 6, CAST(6.0 AS Decimal(18, 1)), CAST(6.0 AS Decimal(18, 1)), 0, NULL, NULL, NULL, 3, NULL, NULL, 6)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (20, 4, CAST(3.5 AS Decimal(18, 1)), CAST(4.0 AS Decimal(18, 1)), 0, 250, 250, 250, 2, 2, 14, 5)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (21, 6, NULL, CAST(2.0 AS Decimal(18, 1)), 0, NULL, NULL, NULL, 3, 2, 14, 6)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (22, 9, NULL, NULL, 0, NULL, NULL, NULL, 3, NULL, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (23, 9, CAST(4.0 AS Decimal(18, 1)), NULL, 0, 0, 0, 0, 3, 3, 3, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (24, 9, CAST(3.5 AS Decimal(18, 1)), NULL, 0, 0, 0, 0, 3, NULL, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (25, 9, CAST(3.5 AS Decimal(18, 1)), NULL, 0, 0, 0, 0, 3, NULL, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (26, 8, CAST(60.0 AS Decimal(18, 1)), NULL, 0, 120, 120, 120, 3, 4, 4, 8)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (27, 9, NULL, NULL, 1, NULL, NULL, NULL, 3, NULL, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (28, 9, NULL, NULL, 0, NULL, NULL, NULL, 3, NULL, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (40, 9, NULL, CAST(40.0 AS Decimal(18, 1)), 0, 150, 150, 150, 3, NULL, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (41, 9, NULL, CAST(65.0 AS Decimal(18, 1)), 0, NULL, NULL, NULL, 3, NULL, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (43, 9, NULL, NULL, 0, NULL, NULL, NULL, 3, NULL, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (44, 9, NULL, NULL, 0, NULL, NULL, NULL, 3, NULL, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (45, 9, NULL, CAST(85.0 AS Decimal(18, 1)), 0, NULL, NULL, NULL, 3, NULL, 15, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (50, 6, NULL, CAST(25.0 AS Decimal(18, 1)), 0, 150, 150, 150, 3, NULL, 16, 6)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (51, 6, NULL, CAST(25.0 AS Decimal(18, 1)), 0, 180, 180, 180, 3, NULL, 16, 6)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (52, 2, NULL, CAST(30.0 AS Decimal(18, 1)), 0, 180, 180, 180, 1, NULL, NULL, 3)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (53, 2, NULL, CAST(30.0 AS Decimal(18, 1)), 0, 220, 220, 220, 1, NULL, NULL, 3)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (54, 6, NULL, CAST(25.0 AS Decimal(18, 1)), 0, NULL, NULL, NULL, 3, NULL, 16, 6)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (55, 6, NULL, CAST(25.0 AS Decimal(18, 1)), 0, NULL, NULL, NULL, 3, NULL, 16, 6)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (56, 6, NULL, CAST(25.0 AS Decimal(18, 1)), 0, NULL, NULL, NULL, 3, NULL, 16, 6)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (57, 2, NULL, CAST(30.0 AS Decimal(18, 1)), 0, NULL, NULL, NULL, 1, NULL, NULL, 3)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (58, 2, NULL, CAST(35.0 AS Decimal(18, 1)), 0, NULL, NULL, NULL, 1, NULL, NULL, 3)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (59, 2, NULL, CAST(30.0 AS Decimal(18, 1)), 0, NULL, NULL, NULL, 1, NULL, NULL, 3)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (60, 9, NULL, NULL, 1, 180, 150, 180, 4, 5, 5, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (61, 9, NULL, NULL, 0, 370, 350, 370, 4, NULL, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (62, 9, NULL, NULL, 0, 370, 350, 370, 4, 6, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (63, 9, NULL, NULL, 0, 370, 350, 370, 4, 7, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (64, 9, NULL, NULL, 0, 370, 350, 370, 4, NULL, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (65, 9, NULL, NULL, 0, 280, 250, 280, 4, NULL, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (66, 9, NULL, NULL, 0, NULL, NULL, NULL, 4, NULL, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (67, 9, NULL, NULL, 0, 280, 250, 280, 4, NULL, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (68, 9, NULL, NULL, 0, 280, 250, 280, 4, NULL, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (69, 9, NULL, NULL, 0, 280, 250, 280, 4, NULL, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (70, 9, NULL, NULL, 0, 180, 150, 180, 4, NULL, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (71, 9, NULL, NULL, 0, 280, 250, 280, 4, NULL, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (72, 9, NULL, NULL, 0, 280, 250, 280, 4, NULL, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (73, 9, NULL, NULL, 0, 280, 250, 280, 4, 8, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (74, 9, NULL, NULL, 0, 280, 250, 280, 4, 8, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (75, 9, NULL, NULL, 0, 370, 350, 370, 4, NULL, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (76, 9, NULL, NULL, 1, NULL, NULL, NULL, 4, NULL, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (77, 9, NULL, NULL, 0, 280, 250, 280, 4, NULL, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (78, 9, NULL, NULL, 0, NULL, NULL, NULL, 4, NULL, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (79, 9, NULL, NULL, 0, NULL, NULL, NULL, 4, NULL, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (90, 8, NULL, NULL, 0, 370, 350, 370, 4, NULL, 20, 8)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (91, 9, NULL, NULL, 0, 280, 250, 280, 4, NULL, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (92, 9, NULL, NULL, 0, 180, 150, 180, 4, NULL, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (93, 9, NULL, NULL, 0, 280, 250, 280, 4, NULL, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (94, 9, NULL, NULL, 0, 180, 150, 180, 4, NULL, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (110, 9, NULL, NULL, 1, NULL, NULL, NULL, 3, 9, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (111, 9, NULL, NULL, 1, NULL, NULL, NULL, 3, 9, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (112, 9, NULL, NULL, 1, NULL, NULL, NULL, 3, 9, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (113, 9, NULL, NULL, 1, NULL, NULL, NULL, 3, 9, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (114, 9, NULL, NULL, 1, NULL, NULL, NULL, 3, 9, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (115, 9, NULL, NULL, 1, NULL, NULL, NULL, 3, 9, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (116, 9, NULL, NULL, 1, NULL, NULL, NULL, 3, 10, 17, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (117, 9, NULL, NULL, 1, NULL, NULL, NULL, 3, 10, 17, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (118, 9, NULL, NULL, 1, NULL, NULL, NULL, 3, 10, 17, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (119, 9, NULL, NULL, 1, NULL, NULL, NULL, 3, 10, 17, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (120, 9, NULL, NULL, 1, NULL, NULL, NULL, 3, 10, 17, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (121, 9, NULL, NULL, 1, NULL, NULL, NULL, 3, 10, 17, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (122, 9, NULL, NULL, 1, NULL, NULL, NULL, 3, 10, 17, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (123, 9, NULL, NULL, 1, NULL, NULL, NULL, 3, 10, 21, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (124, 9, NULL, NULL, 1, NULL, NULL, NULL, 3, 10, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (125, 9, NULL, NULL, 1, NULL, NULL, NULL, 3, 10, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (140, 1, NULL, NULL, 0, 300, 300, 300, 3, NULL, NULL, 1)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (160, 7, CAST(50.0 AS Decimal(18, 1)), CAST(50.0 AS Decimal(18, 1)), 0, 270, 270, 270, 3, 12, 12, 7)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (161, 7, CAST(50.0 AS Decimal(18, 1)), CAST(50.0 AS Decimal(18, 1)), 0, 270, 270, 270, 3, 12, 12, 7)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (162, 7, CAST(50.0 AS Decimal(18, 1)), CAST(50.0 AS Decimal(18, 1)), 0, 270, 270, 270, 3, 12, 12, 7)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (163, 7, CAST(50.0 AS Decimal(18, 1)), CAST(50.0 AS Decimal(18, 1)), 0, 270, 270, 270, 3, 12, 12, 7)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (170, 9, NULL, NULL, 0, NULL, NULL, NULL, 3, NULL, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (171, 6, NULL, CAST(5.5 AS Decimal(18, 1)), 0, NULL, NULL, NULL, NULL, NULL, 1, 6)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (172, 6, NULL, CAST(5.0 AS Decimal(18, 1)), 0, NULL, NULL, NULL, NULL, NULL, NULL, 6)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (173, 6, NULL, CAST(6.0 AS Decimal(18, 1)), 0, NULL, NULL, NULL, NULL, NULL, NULL, 6)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (174, 6, NULL, CAST(7.0 AS Decimal(18, 1)), 0, NULL, NULL, NULL, NULL, NULL, 1, 6)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (175, 9, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, 1, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (176, 9, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (177, 9, NULL, NULL, 1, NULL, NULL, NULL, NULL, 17, 17, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (178, 9, NULL, NULL, 1, NULL, NULL, NULL, NULL, 17, 17, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (179, 9, NULL, NULL, 1, NULL, NULL, NULL, 4, NULL, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (180, 9, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (181, 9, NULL, NULL, 0, 0, 0, 0, 4, NULL, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (182, 9, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (184, 9, NULL, NULL, 1, NULL, NULL, NULL, 3, 10, 10, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (185, 9, NULL, NULL, 1, NULL, NULL, NULL, 3, 10, 10, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (187, 9, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (188, 9, NULL, CAST(40.0 AS Decimal(18, 1)), 0, NULL, NULL, NULL, NULL, NULL, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (189, 9, NULL, NULL, 0, NULL, NULL, NULL, 3, NULL, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (191, 9, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (192, 9, NULL, NULL, 0, NULL, NULL, NULL, 4, NULL, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (193, 9, NULL, NULL, 1, NULL, NULL, NULL, 4, 10, 10, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (194, 9, NULL, NULL, 0, NULL, NULL, NULL, 3, NULL, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (195, 9, NULL, CAST(65.0 AS Decimal(18, 1)), 0, NULL, NULL, NULL, 3, NULL, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (196, 9, NULL, NULL, 0, NULL, NULL, NULL, 3, NULL, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (197, 9, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (198, 9, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, 9)
INSERT [dbo].[CropTypeLinkings] ([CropTypeID], [MannerCropTypeID], [DefaultYield], [DefaultYieldScotland], [IsPerennial], [NMaxLimitEngland], [NMaxLimitWales], [NMaxLimitScotland], [SNSCategoryID], [CropInfoOneQuestionID], [CropInfoOneScotlandQuestionID], [LateSownMannerCropTypeID]) VALUES (199, 6, NULL, CAST(6.0 AS Decimal(18, 1)), 0, NULL, NULL, NULL, NULL, NULL, NULL, 6)
END

GO 

IF EXISTS (SELECT 1 FROM [dbo].[CropTypeLinkings])
BEGIN
    UPDATE [dbo].[CropTypeLinkings] SET [CropInfoOneScotlandQuestionID]=17 WHERE [CropTypeID] IN (122, 177, 178)
    UPDATE [dbo].[CropTypeLinkings] SET [CropInfoOneScotlandQuestionID]=21 WHERE [CropTypeID] = 123
END
GO
IF EXISTS (SELECT 1 FROM [dbo].[CropTypeLinkings])
BEGIN
    UPDATE [dbo].[CropTypeLinkings] SET [CropInfoOneQuestionID]=10 WHERE [CropTypeID] IN (122, 123)
END
GO

IF NOT EXISTS (SELECT 1 FROM [dbo].[InOrganicManureDurations])
BEGIN
    SET IDENTITY_INSERT [dbo].[InOrganicManureDurations] ON 
    INSERT [dbo].[InOrganicManureDurations] ([ID], [Name], [ApplicationDate], [ApplicationMonth]) VALUES (1, N'August to September', 1, 9)
    INSERT [dbo].[InOrganicManureDurations] ([ID], [Name], [ApplicationDate], [ApplicationMonth]) VALUES (2, N'October to December', 15, 11)
    INSERT [dbo].[InOrganicManureDurations] ([ID], [Name], [ApplicationDate], [ApplicationMonth]) VALUES (3, N'January to mid February', 23, 1)
    INSERT [dbo].[InOrganicManureDurations] ([ID], [Name], [ApplicationDate], [ApplicationMonth]) VALUES (4, N'Mid February to early March', 1, 3)
    INSERT [dbo].[InOrganicManureDurations] ([ID], [Name], [ApplicationDate], [ApplicationMonth]) VALUES (5, N'Mid March to early April', 1, 4)
    INSERT [dbo].[InOrganicManureDurations] ([ID], [Name], [ApplicationDate], [ApplicationMonth]) VALUES (6, N'Mid April to early May', 1, 5)
    INSERT [dbo].[InOrganicManureDurations] ([ID], [Name], [ApplicationDate], [ApplicationMonth]) VALUES (7, N'Mid May to early June', 1, 6)
    INSERT [dbo].[InOrganicManureDurations] ([ID], [Name], [ApplicationDate], [ApplicationMonth]) VALUES (8, N'Mid June to July', 7, 7)
    SET IDENTITY_INSERT [dbo].[InOrganicManureDurations] OFF
END

GO
IF NOT EXISTS (SELECT 1 FROM [dbo].[SecondCropLinkings])
BEGIN
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (0, 43, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (0, 44, 1)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (0, 195, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (0, 197, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (0, 198, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (1, 43, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (1, 44, 1)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (1, 195, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (1, 197, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (1, 198, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (2, 43, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (2, 44, 1)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (2, 195, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (2, 197, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (2, 198, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (3, 43, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (3, 44, 1)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (3, 195, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (3, 197, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (3, 198, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (4, 43, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (4, 44, 1)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (4, 195, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (4, 197, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (4, 198, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (5, 43, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (5, 44, 1)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (5, 195, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (5, 197, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (5, 198, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (6, 43, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (6, 44, 1)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (6, 195, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (6, 197, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (6, 198, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (7, 43, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (7, 44, 1)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (7, 195, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (7, 197, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (7, 198, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (8, 43, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (8, 44, 1)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (8, 195, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (8, 197, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (8, 198, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (9, 43, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (9, 44, 1)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (9, 195, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (9, 197, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (9, 198, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (50, 43, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (50, 195, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (50, 197, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (50, 198, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (51, 43, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (51, 195, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (51, 197, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (51, 198, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (52, 43, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (52, 195, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (52, 197, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (52, 198, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (53, 43, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (53, 195, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (53, 197, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (53, 198, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (54, 43, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (54, 195, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (54, 197, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (54, 198, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (55, 2, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (55, 3, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (55, 5, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (55, 7, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (55, 9, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (55, 23, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (55, 25, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (55, 140, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (55, 171, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (55, 172, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (55, 173, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (55, 174, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (55, 199, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (55, 40, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (55, 43, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (55, 44, 1)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (55, 45, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (56, 43, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (56, 195, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (56, 197, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (56, 198, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (57, 43, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (57, 195, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (57, 197, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (57, 198, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (58, 2, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (58, 3, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (58, 5, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (58, 7, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (58, 9, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (58, 23, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (58, 25, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (58, 40, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (58, 43, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (58, 44, 1)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (58, 45, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (58, 140, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (58, 171, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (58, 172, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (58, 173, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (58, 174, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (58, 195, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (58, 197, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (58, 198, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (58, 199, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (59, 43, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (59, 195, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (59, 197, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (59, 198, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (60, 60, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (60, 61, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (60, 62, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (60, 63, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (60, 64, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (60, 65, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (60, 66, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (60, 67, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (60, 68, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (60, 69, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (60, 70, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (60, 71, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (60, 72, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (60, 73, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (60, 74, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (60, 75, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (60, 77, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (60, 78, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (60, 79, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (60, 90, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (60, 91, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (60, 92, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (60, 93, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (60, 94, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (60, 170, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (60, 181, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (60, 182, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (61, 60, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (61, 61, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (61, 62, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (61, 63, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (61, 64, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (61, 65, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (61, 66, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (61, 67, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (61, 68, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (61, 69, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (61, 70, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (61, 71, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (61, 72, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (61, 73, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (61, 74, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (61, 75, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (61, 77, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (61, 78, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (61, 79, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (61, 90, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (61, 91, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (61, 92, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (61, 93, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (61, 94, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (61, 170, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (61, 181, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (61, 182, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (62, 60, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (62, 61, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (62, 62, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (62, 63, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (62, 64, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (62, 65, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (62, 66, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (62, 67, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (62, 68, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (62, 69, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (62, 70, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (62, 71, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (62, 72, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (62, 73, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (62, 74, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (62, 75, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (62, 77, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (62, 78, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (62, 79, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (62, 90, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (62, 91, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (62, 92, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (62, 93, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (62, 94, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (62, 170, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (62, 181, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (62, 182, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (63, 60, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (63, 61, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (63, 62, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (63, 63, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (63, 64, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (63, 65, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (63, 66, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (63, 67, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (63, 68, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (63, 69, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (63, 70, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (63, 71, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (63, 72, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (63, 73, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (63, 74, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (63, 75, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (63, 77, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (63, 78, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (63, 79, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (63, 90, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (63, 91, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (63, 92, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (63, 93, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (63, 94, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (63, 170, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (63, 181, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (63, 182, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (64, 60, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (64, 61, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (64, 62, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (64, 63, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (64, 64, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (64, 65, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (64, 66, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (64, 67, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (64, 68, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (64, 69, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (64, 70, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (64, 71, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (64, 72, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (64, 73, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (64, 74, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (64, 75, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (64, 77, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (64, 78, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (64, 79, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (64, 90, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (64, 91, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (64, 92, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (64, 93, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (64, 94, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (64, 170, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (64, 181, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (64, 182, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (65, 60, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (65, 61, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (65, 62, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (65, 63, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (65, 64, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (65, 65, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (65, 66, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (65, 67, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (65, 68, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (65, 69, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (65, 70, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (65, 71, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (65, 72, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (65, 73, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (65, 74, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (65, 75, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (65, 77, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (65, 78, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (65, 79, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (65, 90, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (65, 91, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (65, 92, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (65, 93, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (65, 94, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (65, 170, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (65, 181, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (65, 182, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (66, 60, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (66, 61, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (66, 62, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (66, 63, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (66, 64, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (66, 65, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (66, 66, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (66, 67, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (66, 68, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (66, 69, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (66, 70, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (66, 71, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (66, 72, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (66, 73, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (66, 74, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (66, 75, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (66, 77, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (66, 78, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (66, 79, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (66, 90, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (66, 91, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (66, 92, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (66, 93, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (66, 94, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (66, 170, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (66, 181, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (66, 182, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (67, 60, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (67, 61, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (67, 62, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (67, 63, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (67, 64, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (67, 65, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (67, 66, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (67, 67, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (67, 68, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (67, 69, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (67, 70, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (67, 71, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (67, 72, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (67, 73, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (67, 74, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (67, 75, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (67, 77, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (67, 78, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (67, 79, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (67, 90, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (67, 91, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (67, 92, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (67, 93, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (67, 94, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (67, 170, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (67, 181, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (67, 182, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (68, 60, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (68, 61, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (68, 62, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (68, 63, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (68, 64, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (68, 65, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (68, 66, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (68, 67, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (68, 68, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (68, 69, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (68, 70, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (68, 71, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (68, 72, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (68, 73, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (68, 74, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (68, 75, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (68, 77, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (68, 78, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (68, 79, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (68, 90, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (68, 91, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (68, 92, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (68, 93, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (68, 94, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (68, 170, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (68, 181, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (68, 182, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (69, 60, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (69, 61, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (69, 62, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (69, 63, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (69, 64, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (69, 65, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (69, 66, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (69, 67, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (69, 68, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (69, 69, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (69, 70, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (69, 71, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (69, 72, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (69, 73, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (69, 74, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (69, 75, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (69, 77, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (69, 78, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (69, 79, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (69, 90, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (69, 91, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (69, 92, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (69, 93, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (69, 94, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (69, 170, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (69, 181, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (69, 182, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (70, 60, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (70, 61, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (70, 62, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (70, 63, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (70, 64, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (70, 65, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (70, 66, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (70, 67, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (70, 68, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (70, 69, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (70, 70, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (70, 71, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (70, 72, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (70, 73, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (70, 74, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (70, 75, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (70, 77, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (70, 78, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (70, 79, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (70, 90, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (70, 91, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (70, 92, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (70, 93, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (70, 94, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (70, 170, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (70, 181, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (70, 182, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (71, 60, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (71, 61, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (71, 62, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (71, 63, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (71, 64, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (71, 65, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (71, 66, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (71, 67, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (71, 68, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (71, 69, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (71, 70, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (71, 71, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (71, 72, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (71, 73, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (71, 74, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (71, 75, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (71, 77, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (71, 78, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (71, 79, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (71, 90, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (71, 91, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (71, 92, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (71, 93, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (71, 94, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (71, 170, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (71, 181, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (71, 182, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (72, 60, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (72, 61, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (72, 62, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (72, 63, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (72, 64, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (72, 65, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (72, 66, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (72, 67, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (72, 68, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (72, 69, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (72, 70, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (72, 71, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (72, 72, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (72, 73, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (72, 74, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (72, 75, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (72, 77, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (72, 78, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (72, 79, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (72, 90, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (72, 91, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (72, 92, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (72, 93, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (72, 94, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (72, 170, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (72, 181, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (72, 182, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (73, 60, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (73, 61, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (73, 62, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (73, 63, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (73, 64, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (73, 65, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (73, 66, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (73, 67, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (73, 68, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (73, 69, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (73, 70, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (73, 71, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (73, 72, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (73, 73, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (73, 74, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (73, 75, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (73, 77, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (73, 78, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (73, 79, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (73, 90, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (73, 91, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (73, 92, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (73, 93, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (73, 94, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (73, 170, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (73, 181, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (73, 182, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (74, 60, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (74, 61, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (74, 62, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (74, 63, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (74, 64, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (74, 65, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (74, 66, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (74, 67, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (74, 68, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (74, 69, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (74, 70, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (74, 71, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (74, 72, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (74, 73, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (74, 74, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (74, 75, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (74, 77, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (74, 78, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (74, 79, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (74, 90, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (74, 91, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (74, 92, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (74, 93, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (74, 94, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (74, 170, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (74, 181, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (74, 182, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (75, 60, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (75, 61, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (75, 62, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (75, 63, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (75, 64, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (75, 65, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (75, 66, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (75, 67, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (75, 68, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (75, 69, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (75, 70, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (75, 71, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (75, 72, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (75, 73, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (75, 74, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (75, 75, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (75, 77, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (75, 78, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (75, 79, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (75, 90, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (75, 91, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (75, 92, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (75, 93, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (75, 94, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (75, 170, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (75, 181, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (75, 182, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (77, 60, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (77, 61, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (77, 62, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (77, 63, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (77, 64, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (77, 65, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (77, 66, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (77, 67, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (77, 68, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (77, 69, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (77, 70, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (77, 71, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (77, 72, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (77, 73, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (77, 74, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (77, 75, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (77, 77, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (77, 78, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (77, 79, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (77, 90, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (77, 91, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (77, 92, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (77, 93, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (77, 94, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (77, 170, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (77, 181, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (77, 182, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (78, 60, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (78, 61, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (78, 62, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (78, 63, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (78, 64, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (78, 65, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (78, 66, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (78, 67, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (78, 68, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (78, 69, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (78, 70, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (78, 71, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (78, 72, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (78, 73, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (78, 74, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (78, 75, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (78, 77, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (78, 78, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (78, 79, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (78, 90, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (78, 91, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (78, 92, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (78, 93, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (78, 94, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (78, 170, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (78, 181, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (78, 182, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (79, 60, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (79, 61, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (79, 62, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (79, 63, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (79, 64, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (79, 65, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (79, 66, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (79, 67, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (79, 68, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (79, 69, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (79, 70, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (79, 71, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (79, 72, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (79, 73, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (79, 74, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (79, 75, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (79, 77, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (79, 78, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (79, 79, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (79, 90, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (79, 91, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (79, 92, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (79, 93, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (79, 94, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (79, 170, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (79, 181, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (79, 182, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (90, 60, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (90, 61, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (90, 62, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (90, 63, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (90, 64, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (90, 65, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (90, 66, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (90, 67, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (90, 68, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (90, 69, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (90, 70, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (90, 71, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (90, 72, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (90, 73, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (90, 74, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (90, 75, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (90, 77, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (90, 78, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (90, 79, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (90, 90, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (90, 91, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (90, 92, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (90, 93, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (90, 94, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (90, 170, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (90, 181, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (90, 182, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (91, 60, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (91, 61, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (91, 62, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (91, 63, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (91, 64, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (91, 65, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (91, 66, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (91, 67, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (91, 68, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (91, 69, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (91, 70, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (91, 71, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (91, 72, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (91, 73, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (91, 74, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (91, 75, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (91, 77, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (91, 78, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (91, 79, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (91, 90, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (91, 91, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (91, 92, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (91, 93, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (91, 94, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (91, 170, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (91, 181, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (91, 182, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (92, 60, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (92, 61, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (92, 62, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (92, 63, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (92, 64, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (92, 65, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (92, 66, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (92, 67, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (92, 68, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (92, 69, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (92, 70, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (92, 71, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (92, 72, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (92, 73, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (92, 74, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (92, 75, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (92, 77, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (92, 78, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (92, 79, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (92, 90, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (92, 91, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (92, 92, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (92, 93, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (92, 94, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (92, 170, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (92, 181, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (92, 182, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (93, 60, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (93, 61, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (93, 62, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (93, 63, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (93, 64, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (93, 65, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (93, 66, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (93, 67, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (93, 68, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (93, 69, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (93, 70, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (93, 71, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (93, 72, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (93, 73, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (93, 74, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (93, 75, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (93, 77, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (93, 78, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (93, 79, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (93, 90, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (93, 91, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (93, 92, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (93, 93, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (93, 94, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (93, 170, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (93, 181, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (93, 182, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (94, 60, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (94, 61, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (94, 62, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (94, 63, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (94, 64, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (94, 65, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (94, 66, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (94, 67, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (94, 68, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (94, 69, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (94, 70, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (94, 71, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (94, 72, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (94, 73, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (94, 74, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (94, 75, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (94, 77, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (94, 78, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (94, 79, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (94, 90, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (94, 91, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (94, 92, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (94, 93, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (94, 94, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (94, 170, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (94, 181, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (94, 182, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (140, 2, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (140, 3, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (140, 5, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (140, 7, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (140, 9, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (140, 23, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (140, 25, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (140, 40, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (140, 43, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (140, 44, 1)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (140, 45, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (140, 171, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (140, 172, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (140, 173, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (140, 174, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (140, 188, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (140, 189, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (140, 195, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (140, 197, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (140, 198, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (140, 199, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (170, 170, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (171, 43, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (171, 44, 1)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (171, 195, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (171, 197, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (171, 198, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (172, 43, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (172, 44, 1)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (172, 195, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (172, 197, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (172, 198, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (173, 43, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (173, 44, 1)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (173, 195, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (173, 197, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (173, 198, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (174, 43, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (174, 44, 1)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (174, 195, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (174, 197, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (174, 198, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (181, 60, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (181, 61, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (181, 62, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (181, 63, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (181, 64, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (181, 65, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (181, 66, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (181, 67, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (181, 68, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (181, 69, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (181, 70, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (181, 71, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (181, 72, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (181, 73, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (181, 74, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (181, 75, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (181, 77, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (181, 78, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (181, 79, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (181, 90, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (181, 91, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (181, 92, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (181, 93, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (181, 94, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (181, 170, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (181, 181, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (181, 182, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (182, 60, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (182, 61, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (182, 62, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (182, 63, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (182, 64, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (182, 65, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (182, 66, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (182, 67, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (182, 68, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (182, 69, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (182, 70, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (182, 71, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (182, 72, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (182, 73, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (182, 74, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (182, 75, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (182, 77, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (182, 78, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (182, 79, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (182, 90, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (182, 91, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (182, 92, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (182, 93, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (182, 94, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (182, 170, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (182, 181, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (182, 182, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (199, 43, 3)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (199, 44, 1)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (199, 195, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (199, 197, 2)
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (199, 198, 2)
END

GO

--12-10-2026 START
IF  EXISTS (SELECT 1 FROM [dbo].[SecondCropLinkings] WHERE FirstCropID in (0,1,2,3,4,5,6,7,8,9,171,172,173,174,199) AND SecondCropID=43 AND RB209CountryID=1)
BEGIN
    UPDATE SecondCropLinkings SET RB209CountryID=3 WHERE FirstCropID in (0,1,2,3,4,5,6,7,8,9,171,172,173,174,199) AND SecondCropID=43
END

IF  EXISTS (SELECT 1 FROM [dbo].[SecondCropLinkings] WHERE FirstCropID in (0,1,2,3,4,5,6,7,8,9,171,172,173,174,199) AND SecondCropID=44 AND RB209CountryID=3)
BEGIN
    UPDATE SecondCropLinkings SET RB209CountryID=1 WHERE FirstCropID in (0,1,2,3,4,5,6,7,8,9,171,172,173,174,199) AND SecondCropID=44
    
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[SecondCropLinkings] WHERE FirstCropID in (199) AND SecondCropID=43)
BEGIN
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (199, 43, 3)
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[SecondCropLinkings] WHERE FirstCropID in (199) AND SecondCropID=44)
BEGIN
    INSERT [dbo].[SecondCropLinkings] ([FirstCropID], [SecondCropID], [RB209CountryID]) VALUES (199, 44, 1)
END

--12-10-2026 END

IF NOT EXISTS (SELECT 1 FROM [dbo].[GrassManagementOptions])
BEGIN
    SET IDENTITY_INSERT [dbo].[GrassManagementOptions] ON 
    INSERT [dbo].[GrassManagementOptions] ([ID], [Name]) VALUES (1, N'Cut only')
    INSERT [dbo].[GrassManagementOptions] ([ID], [Name]) VALUES (2, N'Grazed only')
    INSERT [dbo].[GrassManagementOptions] ([ID], [Name]) VALUES (3, N'Grazed and cut')
    SET IDENTITY_INSERT [dbo].[GrassManagementOptions] OFF
END

GO

IF NOT EXISTS (SELECT 1 FROM [dbo].[GrassTypicalCuts])
BEGIN
    SET IDENTITY_INSERT [dbo].[GrassTypicalCuts] ON 
    INSERT [dbo].[GrassTypicalCuts] ([ID], [Name]) VALUES (1, N'One')
    INSERT [dbo].[GrassTypicalCuts] ([ID], [Name]) VALUES (2, N'Two or more')
    SET IDENTITY_INSERT [dbo].[GrassTypicalCuts] OFF
END

GO

IF NOT EXISTS (SELECT 1 FROM [dbo].[SoilNitrogenSupplyItems])
BEGIN
    SET IDENTITY_INSERT [dbo].[SoilNitrogenSupplyItems] ON 
    INSERT [dbo].[SoilNitrogenSupplyItems] ([ID], [Name],[SoilNitrogenSupplyId]) VALUES (1, N'None',1)
    INSERT [dbo].[SoilNitrogenSupplyItems] ([ID], [Name],[SoilNitrogenSupplyId]) VALUES (2, N'Up to 100kg per hectare',1)
    INSERT [dbo].[SoilNitrogenSupplyItems] ([ID], [Name],[SoilNitrogenSupplyId]) VALUES (3, N'100kg to 250kg per hectare',2)
    INSERT [dbo].[SoilNitrogenSupplyItems] ([ID], [Name],[SoilNitrogenSupplyId]) VALUES (4, N'Over 250kg per hectare',3)
    SET IDENTITY_INSERT [dbo].[SoilNitrogenSupplyItems] OFF
END

GO

--01.04.2026 -- will be removed later
IF EXISTS (SELECT 1 FROM [dbo].[Farms] where [ClimateDataPostCode] IS NULL)
BEGIN
    UPDATE [dbo].[Farms] SET [ClimateDataPostCode]=[Postcode] where [ClimateDataPostCode] IS NULL
END

GO

IF NOT EXISTS (SELECT 1 FROM [dbo].[ExcessWinterRainfallOptions])
BEGIN
    SET IDENTITY_INSERT [dbo].[ExcessWinterRainfallOptions] ON
    INSERT [dbo].[ExcessWinterRainfallOptions] ([ID], [Name], [Value]) VALUES (1, N'High - 250mm or more', 300)
	INSERT [dbo].[ExcessWinterRainfallOptions] ([ID], [Name], [Value]) VALUES (2, N'Moderate - 150mm to 250mm', 200)
	INSERT [dbo].[ExcessWinterRainfallOptions] ([ID], [Name], [Value]) VALUES (3, N'Low - Less than 150mm', 100)
    SET IDENTITY_INSERT [dbo].[ExcessWinterRainfallOptions] OFF
END

GO
IF NOT EXISTS (SELECT 1 FROM [dbo].[PreviousGrassIdMapping])
BEGIN    
    SET IDENTITY_INSERT [dbo].[PreviousGrassIdMapping] ON
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut], IsHighClover, NitrogenUse, PreviousGrassID) VALUES (1, 2, 2, 2, 2, 1,0,0, 1, 'High', 9);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut], IsHighClover, NitrogenUse, PreviousGrassID) VALUES (2, 2, 2, 2, 2, 0,1,0, 1, 'High', 5);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut], IsHighClover, NitrogenUse, PreviousGrassID) VALUES (3, 2, 2, 2, 2, 0,0,1, 1, 'High', 5);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (4, 2, 2, 2, 2, 1,0,0, 0, 'High', 9);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (5, 2, 2, 2, 2, 0,1,0, 0, 'High', 5);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (6, 2, 2, 2, 2, 0,0,1, 0, 'High', 5);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (7, 2, 2, 2, 2, 1,0,0, 0, 'Low', 5);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (8, 2, 2, 2, 2, 0,1,0, 0, 'Low', 2);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (9, 2, 2, 2, 2, 0,0,1, 0, 'Low', 5);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (10, 1, 2, 2, 1, 1,0,0, 1, 'High', 13);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (11, 1, 2, 2, 1, 0,1,0, 1, 'High', 10);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (12, 1, 2, 2, 1, 0,0,1, 1, 'High', 13);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (13, 1, 2, 2, 1, 1,0,0, 0, 'High', 13);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (14, 1, 2, 2, 1, 0,1,0, 0, 'High', 10);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (15, 1, 2, 2, 1, 0,0,1, 0, 'High', 13);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (16, 1, 2, 2, 1, 1,0,0, 0, 'Low', 10);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (17, 1, 2, 2, 1, 0,1,0, 0, 'Low', 10);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (18, 1, 2, 2, 1, 0,0,1, 0, 'Low', 10);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (19, 1, 2, 2, 2, 1,0,0, 1, 'High', 17);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (20, 1, 2, 2, 2, 0,1,0, 1, 'High', 13);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (21, 1, 2, 2, 2, 0,0,1, 1, 'High', 13);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (22, 1, 2, 2, 2, 1,0,0, 0, 'High', 17);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (23, 1, 2, 2, 2, 0,1,0, 0, 'High', 13);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (24, 1, 2, 2, 2, 0,0,1, 0, 'High', 13);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (25, 1, 2, 2, 2, 1,0,0, 0, 'Low', 13);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (26, 1, 2, 2, 2, 0,1,0, 0, 'Low', 10);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (27, 1, 2, 2, 2, 0,0,1, 0, 'Low', 13);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (28, 1, 1, 2, 1, 1,0,0, 1, 'High', 21);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (29, 1, 1, 2, 1, 0,1,0, 1, 'High', 18);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (30, 1, 1, 2, 1, 0,0,1, 1, 'High', 21);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (31, 1, 1, 2, 1, 1,0,0, 0, 'High', 21);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (32, 1, 1, 2, 1, 0,1,0, 0, 'High', 18);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (33, 1, 1, 2, 1, 0,0,1, 0, 'High', 21);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (34, 1, 1, 2, 1, 1,0,0, 0, 'Low', 18);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (35, 1, 1, 2, 1, 0,1,0, 0, 'Low', 18);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (36, 1, 1, 2, 1, 0,0,1, 0, 'Low', 18);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (37, 1, 1, 2, 2, 1,0,0, 1, 'High', 25);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (38, 1, 1, 2, 2, 0,1,0, 1, 'High', 21);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (39, 1, 1, 2, 2, 0,0,1, 1, 'High', 21);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (40, 1, 1, 2, 2, 1,0,0, 0, 'High', 25);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (41, 1, 1, 2, 2, 0,1,0, 0, 'High', 21);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (42, 1, 1, 2, 2, 0,0,1, 0, 'High', 21);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (43, 1, 1, 2, 2, 1,0,0, 0, 'Low', 21);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (44, 1, 1, 2, 2, 0,1,0, 0, 'Low', 18);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (45, 1, 1, 2, 2, 0,0,1, 0, 'Low', 21);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (46, 2, 1, 2, 1, 1,0,0, 1, 'High', 5);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (47, 2, 1, 2, 1, 0,1,0, 1, 'High', 2);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (48, 2, 1, 2, 1, 0,0,1, 1, 'High', 5);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (49, 2, 1, 2, 1, 1,0,0, 0, 'High', 5);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (50, 2, 1, 2, 1, 0,1,0, 0, 'High', 2);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (51, 2, 1, 2, 1, 0,0,1, 0, 'High', 5);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (52, 2, 1, 2, 1, 1,0,0, 0, 'Low', 2);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (53, 2, 1, 2, 1, 0,1,0, 0, 'Low', 2);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (54, 2, 1, 2, 1, 0,0,1, 0, 'Low', 2);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (55, 2, 1, 1, 1, 1,0,0, 1, 'High', 5);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (56, 2, 1, 1, 1, 0,1,0, 1, 'High', 2);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (57, 2, 1, 1, 1, 0,0,1, 1, 'High', 5);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (58, 2, 1, 1, 1, 1,0,0, 0, 'High', 5);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (59, 2, 1, 1, 1, 0,1,0, 0, 'High', 2);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (60, 2, 1, 1, 1, 0,0,1, 0, 'High', 5);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (61, 2, 1, 1, 1, 1,0,0, 0, 'Low', 2);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (62, 2, 1, 1, 1, 0,1,0, 0, 'Low', 2);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (63, 2, 1, 1, 1, 0,0,1, 0, 'Low', 2);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (64, 2, 2, 1, 1, 1,0,0, 1, 'High', 5);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (65, 2, 2, 1, 1, 0,1,0, 1, 'High', 2);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (66, 2, 2, 1, 1, 0,0,1, 1, 'High', 5);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (67, 2, 2, 1, 1, 1,0,0, 0, 'High', 5);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (68, 2, 2, 1, 1, 0,1,0, 0, 'High', 2);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (69, 2, 2, 1, 1, 0,0,1, 0, 'High', 5);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (70, 2, 2, 1, 1, 1,0,0, 0, 'Low', 2);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (71, 2, 2, 1, 1, 0,1,0, 0, 'Low', 2);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (72, 2, 2, 1, 1, 0,0,1, 0, 'Low', 2);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (73, 1, 2, 1, 1, 1,0,0, 1, 'High', 13);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (74, 1, 2, 1, 1, 0,1,0, 1, 'High', 10);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (75, 1, 2, 1, 1, 0,0,1, 1, 'High', 13);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (76, 1, 2, 1, 1, 1,0,0, 0, 'High', 13);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (77, 1, 2, 1, 1, 0,1,0, 0, 'High', 10);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (78, 1, 2, 1, 1, 0,0,1, 0, 'High', 13);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (79, 1, 2, 1, 1, 1,0,0, 0, 'Low', 10);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (80, 1, 2, 1, 1, 0,1,0, 0, 'Low', 10);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (81, 1, 2, 1, 1, 0,0,1, 0, 'Low', 10);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (82, 2, 1, 1, 1, 1,0,0, 1, 'High', 5);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (83, 2, 1, 1, 1, 0,1,0, 1, 'High', 2);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (84, 2, 1, 1, 1, 0,0,1, 1, 'High', 5);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (85, 2, 1, 1, 1, 1,0,0, 0, 'High', 5);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (86, 2, 1, 1, 1, 0,1,0, 0, 'High', 2);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (87, 2, 1, 1, 1, 0,0,1, 0, 'High', 5);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (88, 2, 1, 1, 1, 1,0,0, 0, 'Low', 2);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (89, 2, 1, 1, 1, 0,1,0, 0, 'Low', 2);
    INSERT INTO PreviousGrassIdMapping (ID, FirstHYFieldType, SecondHYFieldType, ThirdHYFieldType, LayDuration, IsGrazedOnly, [IsCutOnly], [IsGrazedNCut],IsHighClover, NitrogenUse, PreviousGrassID) VALUES (90, 2, 1, 1, 1, 0,0,1, 0, 'Low', 2);
    SET IDENTITY_INSERT [dbo].[PreviousGrassIdMapping] OFF
END

--01.04.2026
 IF EXISTS (SELECT 1 FROM [dbo].[PreviousGrassIdMapping] WHERE ID=33)
BEGIN
  UPDATE [dbo].[PreviousGrassIdMapping] SET PreviousGrassID=21 WHERE ID=33
END

GO
IF NOT EXISTS (SELECT 1 FROM [dbo].[GrassHistoryIdMapping])
BEGIN
    DECLARE @Moderate  NVARCHAR(10) = 'Moderate';
    SET IDENTITY_INSERT [dbo].[GrassHistoryIdMapping] ON
    INSERT INTO [GrassHistoryIdMapping] ([ID], [FirstHYFieldType], [SecondHYFieldType], [IsReseeded], [IsHighClover], [NitrogenUse], [SoilGroupCategoryID], [CropGroupCategoryID], [GrassHistoryID]) VALUES (1, 2, NULL, 0, 0, 'High', NULL, NULL, 0);
    INSERT INTO [GrassHistoryIdMapping] ([ID], [FirstHYFieldType], [SecondHYFieldType], [IsReseeded], [IsHighClover], [NitrogenUse], [SoilGroupCategoryID], [CropGroupCategoryID], [GrassHistoryID]) VALUES (2, 2, NULL, 0, 0, @Moderate, NULL, NULL, 1);
    INSERT INTO [GrassHistoryIdMapping] ([ID], [FirstHYFieldType], [SecondHYFieldType], [IsReseeded], [IsHighClover], [NitrogenUse], [SoilGroupCategoryID], [CropGroupCategoryID], [GrassHistoryID]) VALUES (3, 2, NULL, 0, 0, 'Low', NULL, NULL, 2);
    INSERT INTO [GrassHistoryIdMapping] ([ID], [FirstHYFieldType], [SecondHYFieldType], [IsReseeded], [IsHighClover], [NitrogenUse], [SoilGroupCategoryID], [CropGroupCategoryID], [GrassHistoryID]) VALUES (4, 2, NULL, 0, 1, NULL, NULL, NULL, 3);
    INSERT INTO [GrassHistoryIdMapping] ([ID], [FirstHYFieldType], [SecondHYFieldType], [IsReseeded], [IsHighClover], [NitrogenUse], [SoilGroupCategoryID], [CropGroupCategoryID], [GrassHistoryID]) VALUES (5, 2, NULL, 1, 0, 'High', NULL, NULL, 4);
    INSERT INTO [GrassHistoryIdMapping] ([ID], [FirstHYFieldType], [SecondHYFieldType], [IsReseeded], [IsHighClover], [NitrogenUse], [SoilGroupCategoryID], [CropGroupCategoryID], [GrassHistoryID]) VALUES (6, 2, NULL, 1, 0, @Moderate, NULL, NULL, 5);
    INSERT INTO [GrassHistoryIdMapping] ([ID], [FirstHYFieldType], [SecondHYFieldType], [IsReseeded], [IsHighClover], [NitrogenUse], [SoilGroupCategoryID], [CropGroupCategoryID], [GrassHistoryID]) VALUES (7, 2, NULL, 1, 0, 'Low', NULL, NULL, 6);
    INSERT INTO [GrassHistoryIdMapping] ([ID], [FirstHYFieldType], [SecondHYFieldType], [IsReseeded], [IsHighClover], [NitrogenUse], [SoilGroupCategoryID], [CropGroupCategoryID], [GrassHistoryID]) VALUES (8, 2, NULL, 1, 1, NULL, NULL, NULL, 3);
    INSERT INTO [GrassHistoryIdMapping] ([ID], [FirstHYFieldType], [SecondHYFieldType], [IsReseeded], [IsHighClover], [NitrogenUse], [SoilGroupCategoryID], [CropGroupCategoryID], [GrassHistoryID]) VALUES (9, 1, 2, NULL, 0, 'High', NULL, NULL, 4);
    INSERT INTO [GrassHistoryIdMapping] ([ID], [FirstHYFieldType], [SecondHYFieldType], [IsReseeded], [IsHighClover], [NitrogenUse], [SoilGroupCategoryID], [CropGroupCategoryID], [GrassHistoryID]) VALUES (10, 1, 2, NULL, 0, @Moderate, NULL, NULL, 5);
    INSERT INTO [GrassHistoryIdMapping] ([ID], [FirstHYFieldType], [SecondHYFieldType], [IsReseeded], [IsHighClover], [NitrogenUse], [SoilGroupCategoryID], [CropGroupCategoryID], [GrassHistoryID]) VALUES (11, 1, 2, NULL, 0, 'Low', NULL, NULL, 6);
    INSERT INTO [GrassHistoryIdMapping] ([ID], [FirstHYFieldType], [SecondHYFieldType], [IsReseeded], [IsHighClover], [NitrogenUse], [SoilGroupCategoryID], [CropGroupCategoryID], [GrassHistoryID]) VALUES (12, 1, 2, NULL, 1, NULL, NULL, NULL, 5);
    INSERT INTO [GrassHistoryIdMapping] ([ID], [FirstHYFieldType], [SecondHYFieldType], [IsReseeded], [IsHighClover], [NitrogenUse], [SoilGroupCategoryID], [CropGroupCategoryID], [GrassHistoryID]) VALUES (13, 1, 1, NULL, NULL, NULL, 1, NULL, 9);
    INSERT INTO [GrassHistoryIdMapping] ([ID], [FirstHYFieldType], [SecondHYFieldType], [IsReseeded], [IsHighClover], [NitrogenUse], [SoilGroupCategoryID], [CropGroupCategoryID], [GrassHistoryID]) VALUES (14, 1, 1, NULL, NULL, NULL, 2, 1, 7);
    INSERT INTO [GrassHistoryIdMapping] ([ID], [FirstHYFieldType], [SecondHYFieldType], [IsReseeded], [IsHighClover], [NitrogenUse], [SoilGroupCategoryID], [CropGroupCategoryID], [GrassHistoryID]) VALUES (15, 1, 1, NULL, NULL, NULL, 2, 1, 8);
    SET IDENTITY_INSERT [dbo].[GrassHistoryIdMapping] OFF
END

GO


IF NOT EXISTS (SELECT 1 FROM [dbo].[SoilGroupCategories])
BEGIN
    DECLARE @ALL_OTHER_SOIL_TYPES  NVARCHAR(50) = 'All other soil types (other than light sand)';
    
    INSERT INTO [SoilGroupCategories] (ID,SoilTypeID,SoilGroupDescription) values(1,0,'Light sand')
    INSERT INTO [SoilGroupCategories] (ID,SoilTypeID,SoilGroupDescription) values(2,1,@ALL_OTHER_SOIL_TYPES)
    INSERT INTO [SoilGroupCategories] (ID,SoilTypeID,SoilGroupDescription) values(2,2,@ALL_OTHER_SOIL_TYPES)
    INSERT INTO [SoilGroupCategories] (ID,SoilTypeID,SoilGroupDescription) values(2,3,@ALL_OTHER_SOIL_TYPES)
    INSERT INTO [SoilGroupCategories] (ID,SoilTypeID,SoilGroupDescription) values(2,4,@ALL_OTHER_SOIL_TYPES)
    INSERT INTO [SoilGroupCategories] (ID,SoilTypeID,SoilGroupDescription) values(2,5,@ALL_OTHER_SOIL_TYPES)
    INSERT INTO [SoilGroupCategories] (ID,SoilTypeID,SoilGroupDescription) values(2,6,@ALL_OTHER_SOIL_TYPES)
    INSERT INTO [SoilGroupCategories] (ID,SoilTypeID,SoilGroupDescription) values(2,10,@ALL_OTHER_SOIL_TYPES)
    INSERT INTO [SoilGroupCategories] (ID,SoilTypeID,SoilGroupDescription) values(2,11,@ALL_OTHER_SOIL_TYPES)
    INSERT INTO [SoilGroupCategories] (ID,SoilTypeID,SoilGroupDescription) values(2,12,@ALL_OTHER_SOIL_TYPES)
    INSERT INTO [SoilGroupCategories] (ID,SoilTypeID,SoilGroupDescription) values(2,13,@ALL_OTHER_SOIL_TYPES)
    INSERT INTO [SoilGroupCategories] (ID,SoilTypeID,SoilGroupDescription) values(2,14,@ALL_OTHER_SOIL_TYPES)
    INSERT INTO [SoilGroupCategories] (ID,SoilTypeID,SoilGroupDescription) values(2,15,@ALL_OTHER_SOIL_TYPES)
END

GO
IF NOT EXISTS (SELECT 1 FROM [dbo].[CropGroupCategories])
BEGIN
    DECLARE @Group_1  NVARCHAR(10) = 'Group 1';
    DECLARE @Group_2  NVARCHAR(10) = 'Group 2';
    
    INSERT INTO [CropGroupCategories] (ID,CropTypeID,CropGroupDescription) values(1,0,@Group_1)      
    INSERT INTO [CropGroupCategories] (ID,CropTypeID,CropGroupDescription) values(1,1,@Group_1)      
    INSERT INTO [CropGroupCategories] (ID,CropTypeID,CropGroupDescription) values(1,2,@Group_1)      
    INSERT INTO [CropGroupCategories] (ID,CropTypeID,CropGroupDescription) values(1,3,@Group_1)      
    INSERT INTO [CropGroupCategories] (ID,CropTypeID,CropGroupDescription) values(1,4,@Group_1)      
    INSERT INTO [CropGroupCategories] (ID,CropTypeID,CropGroupDescription) values(1,5,@Group_1)      
    INSERT INTO [CropGroupCategories] (ID,CropTypeID,CropGroupDescription) values(1,6,@Group_1)      
    INSERT INTO [CropGroupCategories] (ID,CropTypeID,CropGroupDescription) values(1,7,@Group_1)      
    INSERT INTO [CropGroupCategories] (ID,CropTypeID,CropGroupDescription) values(1,8,@Group_1)      
    INSERT INTO [CropGroupCategories] (ID,CropTypeID,CropGroupDescription) values(1,9,@Group_1)      
    INSERT INTO [CropGroupCategories] (ID,CropTypeID,CropGroupDescription) values(1,171,@Group_1)    
    INSERT INTO [CropGroupCategories] (ID,CropTypeID,CropGroupDescription) values(1,172,@Group_1)    
    INSERT INTO [CropGroupCategories] (ID,CropTypeID,CropGroupDescription) values(1,173,@Group_1)    
    INSERT INTO [CropGroupCategories] (ID,CropTypeID,CropGroupDescription) values(1,174,@Group_1)
    INSERT INTO [CropGroupCategories] (ID,CropTypeID,CropGroupDescription) values(1,110,@Group_1)
    INSERT INTO [CropGroupCategories] (ID,CropTypeID,CropGroupDescription) values(1,111,@Group_1)
    INSERT INTO [CropGroupCategories] (ID,CropTypeID,CropGroupDescription) values(1,112,@Group_1)
    INSERT INTO [CropGroupCategories] (ID,CropTypeID,CropGroupDescription) values(1,113,@Group_1)
    INSERT INTO [CropGroupCategories] (ID,CropTypeID,CropGroupDescription) values(1,114,@Group_1)
    INSERT INTO [CropGroupCategories] (ID,CropTypeID,CropGroupDescription) values(1,115,@Group_1)
    INSERT INTO [CropGroupCategories] (ID,CropTypeID,CropGroupDescription) values(1,116,@Group_1)
    INSERT INTO [CropGroupCategories] (ID,CropTypeID,CropGroupDescription) values(1,117,@Group_1)
    INSERT INTO [CropGroupCategories] (ID,CropTypeID,CropGroupDescription) values(1,118,@Group_1)
    INSERT INTO [CropGroupCategories] (ID,CropTypeID,CropGroupDescription) values(1,119,@Group_1)
    INSERT INTO [CropGroupCategories] (ID,CropTypeID,CropGroupDescription) values(1,120,@Group_1)
    INSERT INTO [CropGroupCategories] (ID,CropTypeID,CropGroupDescription) values(1,121,@Group_1)
    INSERT INTO [CropGroupCategories] (ID,CropTypeID,CropGroupDescription) values(1,122,@Group_1)
    INSERT INTO [CropGroupCategories] (ID,CropTypeID,CropGroupDescription) values(1,123,@Group_1)
    INSERT INTO [CropGroupCategories] (ID,CropTypeID,CropGroupDescription) values(1,124,@Group_1)
    INSERT INTO [CropGroupCategories] (ID,CropTypeID,CropGroupDescription) values(1,125,@Group_1)
    INSERT INTO [CropGroupCategories] (ID,CropTypeID,CropGroupDescription) values(1,170,@Group_1)
    INSERT INTO [CropGroupCategories] (ID,CropTypeID,CropGroupDescription) values(1,184,@Group_1)
    INSERT INTO [CropGroupCategories] (ID,CropTypeID,CropGroupDescription) values(1,185,@Group_1)
    INSERT INTO [CropGroupCategories] (ID,CropTypeID,CropGroupDescription) values(1,196,@Group_1)
    INSERT INTO [CropGroupCategories] (ID,CropTypeID,CropGroupDescription) values(1,26,@Group_1)     
    INSERT INTO [CropGroupCategories] (ID,CropTypeID,CropGroupDescription) values(1,22,@Group_1)
    INSERT INTO [CropGroupCategories] (ID,CropTypeID,CropGroupDescription) values(2,160,@Group_2)  
    INSERT INTO [CropGroupCategories] (ID,CropTypeID,CropGroupDescription) values(2,161,@Group_2)  
    INSERT INTO [CropGroupCategories] (ID,CropTypeID,CropGroupDescription) values(2,162,@Group_2)  
    INSERT INTO [CropGroupCategories] (ID,CropTypeID,CropGroupDescription) values(2,163,@Group_2)
    INSERT INTO [CropGroupCategories] (ID,CropTypeID,CropGroupDescription) values(2,20,@Group_2)   
    INSERT INTO [CropGroupCategories] (ID,CropTypeID,CropGroupDescription) values(2,21,@Group_2)
    INSERT INTO [CropGroupCategories] (ID,CropTypeID,CropGroupDescription) values(2,23,@Group_2)   
    INSERT INTO [CropGroupCategories] (ID,CropTypeID,CropGroupDescription) values(2,181,@Group_2)
    INSERT INTO [CropGroupCategories] (ID,CropTypeID,CropGroupDescription) values(2,24,@Group_2)  
    INSERT INTO [CropGroupCategories] (ID,CropTypeID,CropGroupDescription) values(2,25,@Group_2)
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[LivestockGroups])
BEGIN
    SET IDENTITY_INSERT [dbo].[LivestockGroups] ON     
    INSERT [dbo].[LivestockGroups] ([ID], [Name]) VALUES (1, N'Cattle')
    INSERT [dbo].[LivestockGroups] ([ID], [Name]) VALUES (2, N'Pigs')
    INSERT [dbo].[LivestockGroups] ([ID], [Name]) VALUES (3, N'Poultry')
    INSERT [dbo].[LivestockGroups] ([ID], [Name]) VALUES (4, N'Sheep')
    INSERT [dbo].[LivestockGroups] ([ID], [Name]) VALUES (5, N'Goats, deer or horses')
    SET IDENTITY_INSERT [dbo].[LivestockGroups] OFF    
END

GO
DECLARE @Ostrich NVARCHAR(50) = N'Ostrich';
DECLARE @Horse NVARCHAR(50) = N'Horse';
IF NOT EXISTS (SELECT 1 FROM [dbo].[LivestockTypes])
BEGIN
    
    SET IDENTITY_INSERT [dbo].[LivestockTypes] ON
    INSERT [dbo].[LivestockTypes] ([ID], [LivestockGroupID], [Name], [ScotlandName], [NByUnit], [NByUnitCalc], [P2O5], [P2O5Calc], [Occupancy], [IsGrazing], [OrderBy]) VALUES
    (1, 1, N'Calf (all categories except veal) younger than 2 months', N'Calf, up to 3 months', 8.4, 8.4, 4.6, 4.6, NULL, 1, 1),
    (2, 1, N'Veal calf', NULL, 8.4, 8.4, 4.6, 4.6, NULL,0,2),
    (3, 1, N'Dairy cow from 2 months and less than 12 months', N'Dairy heifer replacement, 3 to 13 months', 35, 35, 12.4, 12.4, NULL,1, 3),
    (4, 1, N'Dairy cow from 12 months up to first calf', N'Dairy heifer replacement, 13 months to first calf ', 61, 61, 25, 25, NULL,1, 4),
    (5, 1, N'Dairy cow after first calf (over 9,000 litres milk yield)', N'Dairy cow (over 9000 litres milk yield)', 115, 115, 52, 52, NULL,1, 5),
    (6, 1, N'Dairy cow after first calf (6,000 to 9,000 litres milk yield)', N'Dairy cow (6000-9000 litres milk yield)', 101, 101, 44, 44, NULL,1, 6),
    (7, 1, N'Dairy cow after first calf (up to 6,000 litres milk yield)', N'Dairy cow (up to 6000 litres milk yield)', 77, 77, 34, 34, NULL,1, 7),
    (8, 1, N'Beef cow or steer (castrated male) from 2 months and less than 12 months', N'Steer/heifer, 3 to 13 months', 33, 33, 12, 12, NULL,1, 8),
    (9, 1, N'Beef cow or steer  from 12 months and less than 24 months', N'Steer/heifer, 13 to 25 months', 50, 50, 15.7, 15.7, NULL,1, 9),
    (10, 1, N'Female or steer for slaughter 24 months and over', N'Steer/heifer, over 25 months', 50, 50, 22, 22, NULL,1, 10),
    (11, 1, N'Female for breeding 24 months and over weighing up to 500 kg', N'Beef suckler cow (up to 500 kg)', 61, 61, 24, 24, NULL,1, 11),
    (12, 1, N'Female for breeding 25 months and over weighing over 500 kg', N'Beef suckler cow (over 500 kg)', 83, 83, 31, 31, NULL,1, 12),
    (13, 1, N'Non-breeding bull 2 months and over', N'Bull beef, 3 months and over', 54, 54, 8.8, 8.8, NULL,1, 13),
    (14, 1, N'Bull for breeding from 2 and less than 24 months', N'Bull for breeding, 3 to 25 months', 50, 50, 15.7, 15.7, NULL,1, 14),
    (15, 1, N'Bull for breeding from 24 months', N'Bull for breeding, over 25 months', 48, 48, 22, 22, NULL,1, 15),
    (16, 2, N'Weaner place, 7 to 13 kg', N'Weaner place (7 to 13 kg)', 1, 1, 0.34, 0.34, 71,0, 16),
    (17, 2, N'Weaner place, 13 to 31 kg', N'Weaner place (13 to 31 kg)', 4.2, 4.2, 1.8, 1.8, 82,0, 17),
    (18, 2, N'Grower place, 31 to 66 kg (dry fed)', N'Grower place 31 to 66 kg - dry fed', 7.7, 7.7, 3.9, 3.9, 88,0, 18),
    (19, 2, N'Grower place, 31 to 66 kg (liquid fed)', N'Grower place 31 to 66 kg - liquid fed', 7.7, 7.7, 3.9, 3.9, 88,0, 19),
    (20, 2, N'Finisher place, 66 kg and over (dry fed)', N'Finisher place 66 kg to slaughter - dry fed', 10.6, 10.6, 5.6,5.6, 86,0, 20),
    (21, 2, N'Finisher place, 66 kg and over (liquid fed)', N'Finisher place 66 kg to slaughter - liquid fed', 10.6, 10.6, 5.6, 5.6,86,0, 21),
    (22, 2, N'Maiden gilt place, 66 kg and over', N'Maiden gilt place', 11.1, 11.1, 5.8, 5.8, 80,0, 22),
    (23, 2, N'Sow place, 66 kg and over, with litter, up to 7 kg, fed on diet supplement with synthetic amino acids', N'Sow place (including litter up to 7 kg) fed on a diet supplemented with synthetic amino acids', 16, 16, 13.5, 13.5, 100,0, 23),
    (24, 2, N'Sow place, 66 kg and over, with litter, up to 7 kg, diet without synthetic amino acids (low protein diet)', N'Sow place (including litter up to 7 kg) fed on a diet without synthetic amino acids', 18, 18, 13.5, 13.5, 100,0, 24),
    (25, 2, N'Breeding boar from 66 kg to 150 kg', N'Breeding boar 66 kg to 150 kg', 12, 12, 6.5, 6.5, 100,0, 25),
    (26, 2, N'Breeding boar, 150 kg and over', N'Breeding boar over 150 kg', 17.5, 17.5, 10.2, 10.2, 100,0, 26),
    (27, 3, N'Replacement layer pullet places, up to 17 weeks', N'Laying chickens up to 17 weeks', 210, 210, 150, 150, 89,0, 27), 
    (28, 3, N'Laying hens in cages, 17 weeks and over', N'Laying chickens (caged) over 17 weeks', 400, 400, 350, 350, 97,0, 28), 
    (29, 3, N'Laying hen places, free range, 17 weeks and over', N'Laying chickens (free range) over 17 weeks', 530, 530, 390, 390, 97,0, 29),     
    (30, 3, N'Broiler places ', N'Broiler chickens (table)', 330, 330, 220, 220, 85,0, 30), 
    (31, 3, N'Replacement broiler breeder pullet places, up to 25 weeks', N'Broiler chickens (breeder) up to 25 weeks', 290, 290, 260, 260, 92,0, 31),
    (32, 3, N'Broiler breeder places, 25 weeks and over ', N'Broiler chickens (breeder) 25 weeks and over', 700, 700, 520, 520, 95,0, 32), 
    (33, 3, N'Turkey places (male)', N'Turkeys (male)', 1230, 1230, 1020, 1020, 90,0, 33), 
    (34, 3, N'Turkey places (female)', N'Turkeys (female)', 910, 910, 740, 740, 88,0, 34), 
    (35, 3, N'Duck places', N'Ducks', 750, 750, 730, 730, 83,0, 35), 
    (36, 3, @Ostrich, @Ostrich, 1.4, 1.4, 6.8, 6.8, 100,0, 36),
    (37, 4, N'Lamb, 6 to 9 months', N'Lamb (from 6 months up to 9 months)', 2, 2, 0.28, 0.28, NULL,1, 37),
    (38, 4, N'Lamb, 9 months and over, to first lambing, first tupping or slaughter', N'Lamb/hogg (from 9 months old to first lambing, tupping or slaughter)', 1.4, 1.4, 0.77, 0.77, NULL,1, 38),
    (39, 4, N'Sheep, less than 60 kg, after lambing or tupping.  For ewes this includes one or more suckled lambs up to 6 months', N'Sheep up to 60 kg (inc lamb to 6 months where applicable)', 7.6, 7.6, 3.2, 3.2, NULL,1, 39),
    (40, 4, N'Sheep, over 60 kg, after lambing or tupping.  For ewes this includes one or more suckled lambs up to 6 months', N'Sheep over 60 kg (inc lamb to 6 months where applicable)', 11.9, 11.9, 3.7, 3.7, NULL,1, 40),
    (41, 5, N'Goat ', N'Goat', 15, 15, 6.9, 6.9, NULL,1, 41),
    (42, 5, N'Deer for breeding', N'Breeding deer', 15.2, 15.2, 6.4, 6.4, NULL,1, 42),
    (43, 5, N'Deer, other', N'Deer (other)', 12, 12, 4.3, 4.3, NULL,1, 43),
    (44, 5, @Horse, @Horse, 21, 21, 20, 20, NULL,1, 44);
    SET IDENTITY_INSERT [dbo].[LivestockTypes] OFF
END

--16-11-2026 Scotland livestock type names
IF EXISTS (SELECT 1 FROM [dbo].[LivestockTypes])
BEGIN
UPDATE [dbo].[LivestockTypes] SET [ScotlandName] = N'Calf, up to 3 months' WHERE [ID] = 1
UPDATE [dbo].[LivestockTypes] SET [ScotlandName] = N'Dairy heifer replacement, 3 to 13 months' WHERE [ID] = 3
UPDATE [dbo].[LivestockTypes] SET [ScotlandName] = N'Dairy heifer replacement, 13 months to first calf ' WHERE [ID] = 4
UPDATE [dbo].[LivestockTypes] SET [ScotlandName] = N'Dairy cow (over 9000 litres milk yield)' WHERE [ID] = 5
UPDATE [dbo].[LivestockTypes] SET [ScotlandName] = N'Dairy cow (6000-9000 litres milk yield)' WHERE [ID] = 6
UPDATE [dbo].[LivestockTypes] SET [ScotlandName] = N'Dairy cow (up to 6000 litres milk yield)' WHERE [ID] = 7
UPDATE [dbo].[LivestockTypes] SET [ScotlandName] = N'Steer/heifer, 3 to 13 months' WHERE [ID] = 8
UPDATE [dbo].[LivestockTypes] SET [ScotlandName] = N'Steer/heifer, 13 to 25 months' WHERE [ID] = 9
UPDATE [dbo].[LivestockTypes] SET [ScotlandName] = N'Steer/heifer, over 25 months' WHERE [ID] = 10
UPDATE [dbo].[LivestockTypes] SET [ScotlandName] = N'Beef suckler cow (up to 500 kg)' WHERE [ID] = 11
UPDATE [dbo].[LivestockTypes] SET [ScotlandName] = N'Beef suckler cow (over 500 kg)' WHERE [ID] = 12
UPDATE [dbo].[LivestockTypes] SET [ScotlandName] = N'Bull beef, 3 months and over' WHERE [ID] = 13
UPDATE [dbo].[LivestockTypes] SET [ScotlandName] = N'Bull for breeding, 3 to 25 months' WHERE [ID] = 14
UPDATE [dbo].[LivestockTypes] SET [ScotlandName] = N'Bull for breeding, over 25 months' WHERE [ID] = 15
UPDATE [dbo].[LivestockTypes] SET [ScotlandName] = N'Weaner place (7 to 13 kg)' WHERE [ID] = 16
UPDATE [dbo].[LivestockTypes] SET [ScotlandName] = N'Weaner place (13 to 31 kg)' WHERE [ID] = 17
UPDATE [dbo].[LivestockTypes] SET [ScotlandName] = N'Grower place 31 to 66 kg - dry fed' WHERE [ID] = 18
UPDATE [dbo].[LivestockTypes] SET [ScotlandName] = N'Grower place 31 to 66 kg - liquid fed' WHERE [ID] = 19
UPDATE [dbo].[LivestockTypes] SET [ScotlandName] = N'Finisher place 66 kg to slaughter - dry fed' WHERE [ID] = 20
UPDATE [dbo].[LivestockTypes] SET [ScotlandName] = N'Finisher place 66 kg to slaughter - liquid fed' WHERE [ID] = 21
UPDATE [dbo].[LivestockTypes] SET [ScotlandName] = N'Maiden gilt place' WHERE [ID] = 22
UPDATE [dbo].[LivestockTypes] SET [ScotlandName] = N'Sow place (including litter up to 7 kg) fed on a diet supplemented with synthetic amino acids' WHERE [ID] = 23
UPDATE [dbo].[LivestockTypes] SET [ScotlandName] = N'Sow place (including litter up to 7 kg) fed on a diet without synthetic amino acids' WHERE [ID] = 24
UPDATE [dbo].[LivestockTypes] SET [Name] = N'Breeding boar from 66 kg to 150 kg', [ScotlandName] = N'Breeding boar 66 kg to 150 kg' WHERE [ID] = 25
UPDATE [dbo].[LivestockTypes] SET [ScotlandName] = N'Breeding boar over 150 kg' WHERE [ID] = 26
UPDATE [dbo].[LivestockTypes] SET [ScotlandName] = N'Laying chickens up to 17 weeks' WHERE [ID] = 27
UPDATE [dbo].[LivestockTypes] SET [ScotlandName] = N'Laying chickens (caged) over 17 weeks' WHERE [ID] = 28
UPDATE [dbo].[LivestockTypes] SET [ScotlandName] = N'Laying chickens (free range) over 17 weeks' WHERE [ID] = 29
UPDATE [dbo].[LivestockTypes] SET [ScotlandName] = N'Broiler chickens (table)' WHERE [ID] = 30
UPDATE [dbo].[LivestockTypes] SET [ScotlandName] = N'Broiler chickens (breeder) up to 25 weeks' WHERE [ID] = 31
UPDATE [dbo].[LivestockTypes] SET [ScotlandName] = N'Broiler chickens (breeder) 25 weeks and over' WHERE [ID] = 32
UPDATE [dbo].[LivestockTypes] SET [ScotlandName] = N'Turkeys (male)' WHERE [ID] = 33
UPDATE [dbo].[LivestockTypes] SET [ScotlandName] = N'Turkeys (female)' WHERE [ID] = 34
UPDATE [dbo].[LivestockTypes] SET [ScotlandName] = N'Ducks' WHERE [ID] = 35
UPDATE [dbo].[LivestockTypes] SET [ScotlandName] = @Ostrich WHERE [ID] = 36
UPDATE [dbo].[LivestockTypes] SET [ScotlandName] = N'Lamb (from 6 months up to 9 months)' WHERE [ID] = 37
UPDATE [dbo].[LivestockTypes] SET [ScotlandName] = N'Lamb/hogg (from 9 months old to first lambing, tupping or slaughter)' WHERE [ID] = 38
UPDATE [dbo].[LivestockTypes] SET [ScotlandName] = N'Sheep up to 60 kg (inc lamb to 6 months where applicable)' WHERE [ID] = 39
UPDATE [dbo].[LivestockTypes] SET [ScotlandName] = N'Sheep over 60 kg (inc lamb to 6 months where applicable)' WHERE [ID] = 40
UPDATE [dbo].[LivestockTypes] SET [ScotlandName] = N'Goat' WHERE [ID] = 41
UPDATE [dbo].[LivestockTypes] SET [ScotlandName] = N'Breeding deer' WHERE [ID] = 42
UPDATE [dbo].[LivestockTypes] SET [ScotlandName] = N'Deer (other)' WHERE [ID] = 43
UPDATE [dbo].[LivestockTypes] SET [ScotlandName] = @Horse WHERE [ID] = 44
END



GO

IF NOT EXISTS (SELECT 1 FROM [dbo].[MaterialStates])
BEGIN
    SET IDENTITY_INSERT [dbo].[MaterialStates] ON
    INSERT INTO [MaterialStates] (ID,Name) values(1,'Dirty water store')
    INSERT INTO [MaterialStates] (ID,Name) values(2,'Slurry store')
    INSERT INTO [MaterialStates] (ID,Name) values(3,'Solid manure store (on yards or in livestock housing)')
    SET IDENTITY_INSERT [dbo].[MaterialStates] OFF
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[StorageTypes])
BEGIN
    SET IDENTITY_INSERT [dbo].[StorageTypes] ON
    INSERT INTO [StorageTypes] (ID,[Name],[FreeBoardheight]) values(1,'Square or rectangular store',0.3)
    INSERT INTO [StorageTypes] (ID,[Name],[FreeBoardheight]) values(2,'Circular store',0.3)
    INSERT INTO [StorageTypes] (ID,[Name],[FreeBoardheight]) values(3,'Earth banked lagoon',0.75)
    INSERT INTO [StorageTypes] (ID,[Name],[FreeBoardheight]) values(4,'Storage bag',0)
    SET IDENTITY_INSERT [dbo].[StorageTypes] OFF
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[SolidManureTypes])
BEGIN
    SET IDENTITY_INSERT [dbo].[SolidManureTypes] ON
    INSERT INTO [SolidManureTypes] (ID,[Name],[Density]) values(9,'Manure from other poultry',0.5)
    INSERT INTO [SolidManureTypes] (ID,[Name],[Density]) values(10,'Manure from laying hens',0.9)
    INSERT INTO [SolidManureTypes] (ID,[Name],[Density]) values(11,'Solid livestock manure (not from poultry)',0.7)
    SET IDENTITY_INSERT [dbo].[SolidManureTypes] OFF
END

GO
IF NOT EXISTS (SELECT 1 FROM [dbo].[BankSlopeAngles])
BEGIN
    SET IDENTITY_INSERT [dbo].[BankSlopeAngles] ON
    INSERT INTO [BankSlopeAngles] (ID,[Name],[Angle],[Slope]) values(1,'1 in 0.5 (63 degrees)',63,1)
    INSERT INTO [BankSlopeAngles] (ID,[Name],[Angle],[Slope]) values(2,'1 in 0.75 (53 degrees)',53,1.5)
    INSERT INTO [BankSlopeAngles] (ID,[Name],[Angle],[Slope]) values(3,'1 in 1 (45 degrees)',45,2)
    INSERT INTO [BankSlopeAngles] (ID,[Name],[Angle],[Slope]) values(4,'1 in 1.5 (33.7 degrees)',33.7,3)
    INSERT INTO [BankSlopeAngles] (ID,[Name],[Angle],[Slope]) values(5,'1 in 2 (26.5 degrees)',26.5,4)
    INSERT INTO [BankSlopeAngles] (ID,[Name],[Angle],[Slope]) values(6,'1 in 2.5 (21.8 degrees)',21.8,5)
    SET IDENTITY_INSERT [dbo].[BankSlopeAngles] OFF
END
GO

IF NOT EXISTS (SELECT 1 FROM [dbo].[WarningCodes])
BEGIN
    SET IDENTITY_INSERT [dbo].[WarningCodes] ON
    INSERT INTO [WarningCodes] (ID,[Name]) values(0,'Organic Manure N field limit')
    INSERT INTO [WarningCodes] (ID,[Name]) values(1,'Closed spreading period for the application of readily available nitrogen organic manure')
    INSERT INTO [WarningCodes] (ID,[Name]) values(2,'Maximum application rate for high readily available nitrogen organic manure during the closed spreading period')
    INSERT INTO [WarningCodes] (ID,[Name]) values(3,'High N manures bare')
    INSERT INTO [WarningCodes] (ID,[Name]) values(4,'Minimum of 3 weeks between applications from the end of the closed spreading period to the end of February')
    INSERT INTO [WarningCodes] (ID,[Name]) values(5,'Closed spreading period for the application of inorganic nitrogen fertiliser')
    INSERT INTO [WarningCodes] (ID,[Name]) values(6,'N max limit')
    INSERT INTO [WarningCodes] (ID,[Name]) values(7,'Organic farm high N')
    INSERT INTO [WarningCodes] (ID,[Name]) values(8,'Maximum application rate for high readily available nitrogen organic manure during your closed spreading period')
    INSERT INTO [WarningCodes] (ID,[Name]) values(9,'Field application limit green compost 2 Year')
    INSERT INTO [WarningCodes] (ID,[Name]) values(10,'Field application limit green compost 4 Year')
    INSERT INTO [WarningCodes] (ID,[Name]) values(11,'Manure application limit close Feb 2014')
    INSERT INTO [WarningCodes] (ID,[Name]) values(12,'Organic manure field limit composts')
    INSERT INTO [WarningCodes] (ID,[Name]) values(51,'Maximum application rate for inorganic nitrogen fertiliser to this crop during the closed spreading period')
    INSERT INTO [WarningCodes] (ID,[Name]) values(81,'Maximum application rate for slurry or poultry manure between the end of the closed spreading period and the end of February')
    SET IDENTITY_INSERT [dbo].[WarningCodes] OFF
END

GO
IF NOT EXISTS (SELECT 1 FROM [dbo].[WarningLevels])
BEGIN
    SET IDENTITY_INSERT [dbo].[WarningLevels] ON
    INSERT INTO [WarningLevels] (ID,[Name]) values(0,'Field')
    INSERT INTO [WarningLevels] (ID,[Name]) values(1,'Manure')
    INSERT INTO [WarningLevels] (ID,[Name]) values(2,'Fertiliser')
    INSERT INTO [WarningLevels] (ID,[Name]) values(3,'Crop')
    INSERT INTO [WarningLevels] (ID,[Name]) values(4,'Rainfall')
    SET IDENTITY_INSERT [dbo].[WarningLevels] OFF
END

GO
IF NOT EXISTS (SELECT 1 FROM [dbo].[Warnings])
BEGIN

DECLARE 
        @NVZ_OFFENCE_COMMON NVARCHAR(MAX) = N'It is an offence to breach the Nitrate Vulnerable Zone rules, and you should consider reducing the amount of nitrogen from organic manures.',

        @NVZ_OFFENCE_RATE NVARCHAR(MAX) = N'It is an offence to breach the Nitrate Vulnerable Zone rules, and you should consider reducing the application rate of high readily available nitrogen manures.',

        @NVZ_OFFENCE_FERT NVARCHAR(MAX) = N'It is an offence to breach the Nitrate Vulnerable Zone rules, and you should consider reducing the application rate of inorganic nitrogen fertiliser.',

        @NVZ_OFFENCE_DATE NVARCHAR(MAX) = N'It is an offence to breach the Nitrate Vulnerable Zone rules, and you should consider applying outside the closed spreading period.',

        @WATER_OFFENCE_COMMON NVARCHAR(MAX) = N'It is an offence to breach the Water Resources (Control of Agricultural Pollution) Regulations 2021 (Wales), and you should consider reducing the amount of nitrogen from organic manures.',

        @WATER_OFFENCE_RATE NVARCHAR(MAX) = N'It is an offence to breach the Water Resources (Control of Agricultural Pollution) Regulations 2021 (Wales), and you should consider reducing the application rate of inorganic nitrogen fertiliser.',

        @HEADER_FERT NVARCHAR(200) = N'Closed period for the application of inorganic nitrogen fertiliser',

        @HEADER_ORGANIC NVARCHAR(200) = N'Closed period for the application of high N organic manure',

        @ORGANICMANURENFIELDLIMIT NVARCHAR(200) = N'ORGANICMANURENFIELDLIMIT',

         @ORGANICMANURENFIELDLIMITCOMPOST NVARCHAR(200) = N'ORGANICMANURENFIELDLIMITCOMPOST',
        
        @HIGHNORGANICMANURECLOSEDPERIOD NVARCHAR(200) = N'HIGHNORGANICMANURECLOSEDPERIOD',

        @NITROFERTCLOSEDPERIOD NVARCHAR(200) = N'NITROFERTCLOSEDPERIOD',

        @INORGNMAXRATEBRASSICA NVARCHAR(200) = N'INORGNMAXRATEBRASSICA',

        @INORGNMAXRATEGRASS NVARCHAR(200) = N'INORGNMAXRATEGRASS',

        @INORGFERTDATEONLY NVARCHAR(200) = N'INORGFERTDATEONLY',

        @NMAXLIMIT NVARCHAR(200) = N'NMAXLIMIT',

        @SLURRYMAXRATE NVARCHAR(200)= N'SLURRYMAXRATE',
        @POULTRYMANUREMAXAPPLICATIONRATE NVARCHAR(200) = N'POULTRYMANUREMAXAPPLICATIONRATE',

        @ALLOWWEEKSBETWEENSLURRYPOULTRYAPPLICATIONS NVARCHAR(200) = N'ALLOWWEEKSBETWEENSLURRYPOULTRYAPPLICATIONS',

        @MANUREAPPLICATIONLIMIT NVARCHAR(200) = N'Manure application limit between the end of the closed spreading period and the end of February',
        
        @CLOSEDPERIODAPPLICATIONRATE_ORGANICFARM NVARCHAR(200) = N'Closed period and maximum application rate for high N organic manure on a registered organic farm',
        
        @APPLICATIONDATEINSIDE_CLOSEDPERIOD NVARCHAR(500) = N'The application date you entered is inside your closed spreading period for applying high readily available nitrogen organic manure',
        
        @APPLICATIONTAKEYOUOVERMAXIMUMAPPLICATIONRATEDURINGCLOSEDPERIOD NVARCHAR(MAX) = N'This application will take you over the maximum application rate for high readily available nitrogen organic manure during your closed spreading period',
        
        @ITISANOFFENCETOBREACHTHE_NITRATEVULNERABLEZONERULES NVARCHAR(MAX) = N'It is an offence to breach the Nitrate Vulnerable Zone rules, and you should consider reducing the application rate of high readily available nitrogen organic manure.',
        
        @CLOSEDPERIODMANUFACTUREDNITROGEN NVARCHAR(MAX) = N'Closed period for the application of manufactured nitrogen fertilisers.',
        
        @DATEENTEREDINSIDECLOSEDPERIODFERTILISER NVARCHAR(MAX) = N'The application date you entered is inside your closed spreading period for applying inorganic nitrogen fertiliser',
        
        @MAXIMUMAPPLICATIONRATEFORINORGANICNITROGENFERTILISER NVARCHAR(MAX) = N'This application will take you over the maximum application rate for inorganic nitrogen fertiliser to this crop during the closed spreading period for applying inorganic nitrogen fertiliser',
        
        @CLOSEDPERIODFORINORGANICNITROGENFERTILISER NVARCHAR(MAX) = N'Closed spreading period for the application of inorganic nitrogen fertiliser',
        
        @RATEFORINORGANICNITROGENFERTILISERTOTHISCROPDURINGTHECLOSEDPERIOD NVARCHAR(MAX) = N'This application will take you over the maximum application rate for inorganic nitrogen fertiliser to this crop during the closed spreading period',
         
         @NMAXPARA1FORENGLANDANDSCOTLAND NVARCHAR(MAX) = N'This application may take you over the maximum nitrogen rate limit (N-max) for this crop',

         @NMAXPARA2FORENGLANDANDSCOTLAND NVARCHAR(MAX) = N'The Nitrate Vulnerable Zone rules include a limit on the average amount of inorganic fertiliser nitrogen and crop-available nitrogen in organic manure that you can apply to most crops each year - this is known as the N-max limit.'
         + CHAR(13) + CHAR(10) + N'The N-max limit for {0} is {1}kg of nitrogen per hectare. This limit can be increased for individual fields under certain circumstances. The adjusted N-max limit for this field is {2}kg of nitrogen per hectare.'
         + CHAR(13) + CHAR(10) + N'You can apply more than the adjusted N-max limit to a field, if you apply less to another field growing this crop type, and you comply with the adjusted N-max limit averaged across all fields growing this crop type on the farm.'
         + CHAR(13) + CHAR(10) + N'You can check your compliance with the N-max limit for all fields growing this crop by producing an N-max report.',
         @GREENCOMPOSTAPPLIEDSTANDARD NVARCHAR(MAX) = N'The green compost or green/food compost applied must be produced in accordance with the standards set out in PAS 100 (Specification for composted material) and must not contain livestock manure',
         @ORGANICMANURENFIELDLIMITCOMPOSTPAS NVARCHAR(MAX) = N'ORGANICMANURENFIELDLIMITCOMPOSTPAS';
     
    SET IDENTITY_INSERT [dbo].[Warnings] ON
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (1, @ORGANICMANURENFIELDLIMIT, 1, N'Organic Manure N field limit', N'This application will take you over the organic manure nitrogen field limit', N'The Nitrate Vulnerable Zone (NVZ) rules state that the total amount of nitrogen from all organic manures you apply in any 12 month period on any single hectare of your land must not exceed 250kg.', @NVZ_OFFENCE_COMMON,0, 1)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (2, @ORGANICMANURENFIELDLIMITCOMPOST, 1, N'Organic Manure N Field Limit for compost worked into the soil', N'This application will take you over the organic manure nitrogen field limit for compost', N'The Nitrate Vulnerable Zone (NVZ) rules state that the total amount of nitrogen from all green and green/food compost you apply in any 2-year period on any single hectare of your land must not exceed 500kg.', @NVZ_OFFENCE_COMMON,0,1)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (3, N'ORGANICMANURENFIELDLIMITCOMPOSTMULCH', 1, N'Organic Manure N Field Limit for compost applied as a mulch', N'This application will take you over the organic manure nitrogen field limit for compost applied to orchard land', N'The Nitrate Vulnerable Zone (NVZ) rules state that the total amount of nitrogen from all green and green/food compost you apply in any 4-year period on any single hectare of orchard land must not exceed 1000kg.', @NVZ_OFFENCE_COMMON,0,1)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (4, @NMAXLIMIT, 1, N'N-max limit',@NMAXPARA1FORENGLANDANDSCOTLAND, @NMAXPARA2FORENGLANDANDSCOTLAND, N'It is an offence to breach the Nitrate Vulnerable Zone rules, and you should consider reducing the amount inorganic fertiliser nitrogen and crop-available nitrogen from organic manures you apply.',6,0)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (5, @HIGHNORGANICMANURECLOSEDPERIOD, 1, @HEADER_ORGANIC, @APPLICATIONDATEINSIDE_CLOSEDPERIOD, NULL, @NVZ_OFFENCE_DATE,1,1)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (6, N'HIGHNORGANICMANURECLOSEDPERIODORGANICFARM', 1, @CLOSEDPERIODAPPLICATIONRATE_ORGANICFARM, @APPLICATIONDATEINSIDE_CLOSEDPERIOD, NULL, @NVZ_OFFENCE_DATE,1,1)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (7, N'HIGHNORGANICMANUREMAXRATE', 1, @CLOSEDPERIODAPPLICATIONRATE_ORGANICFARM, @APPLICATIONTAKEYOUOVERMAXIMUMAPPLICATIONRATEDURINGCLOSEDPERIOD, N'The Nitrate Vulnerable Zone (NVZ) rules state that on organic farms the application rate of high readily available nitrogen manures on this crop type between the start of the closed spreading period and the end of February must not exceed 150kg of total nitrogen per hectare.', @NVZ_OFFENCE_RATE,8,1)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (8, N'HIGHNORGANICMANUREMAXRATEWEEKS', 1, @CLOSEDPERIODAPPLICATIONRATE_ORGANICFARM, @APPLICATIONTAKEYOUOVERMAXIMUMAPPLICATIONRATEDURINGCLOSEDPERIOD, N'The Nitrate Vulnerable Zone (NVZ) rules state that on organic farms the application rate of high readily available nitrogen manures on this crop type between the start of the closed spreading period and the end of February must not exceed 150kg of total nitrogen per hectare, and that no more than 50kg of total nitrogen can be applied every 4 weeks.', @NVZ_OFFENCE_RATE,8,1)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (9, N'HIGHNORGANICMANUREMAXRATEGRASS', 1, @CLOSEDPERIODAPPLICATIONRATE_ORGANICFARM, @APPLICATIONTAKEYOUOVERMAXIMUMAPPLICATIONRATEDURINGCLOSEDPERIOD, N'The Nitrate Vulnerable Zone (NVZ) rules state that on organic farms the application rate of high readily available nitrogen manures on grass between the start of the closed spreading period and end of October must not exceed 150kg of total nitrogen per hectare, and that no more than 40kg of total nitrogen can be applied at any one time.', @NVZ_OFFENCE_RATE,8,1)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (10, N'HIGHNORGANICMANUREMAXRATEOSR', 1, @CLOSEDPERIODAPPLICATIONRATE_ORGANICFARM, @APPLICATIONTAKEYOUOVERMAXIMUMAPPLICATIONRATEDURINGCLOSEDPERIOD, N'The Nitrate Vulnerable Zone (NVZ) rules state that on organic farms the application rate of high readily available nitrogen manures on winter oilseed rape between the start of the closed spreading period and end of October must not exceed 150kg of total nitrogen per hectare.', @NVZ_OFFENCE_RATE,8,1)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (11, N'HIGHNORGANICMANUREDATEONLY', 1, @CLOSEDPERIODAPPLICATIONRATE_ORGANICFARM, @APPLICATIONDATEINSIDE_CLOSEDPERIOD, NULL, @NVZ_OFFENCE_DATE,1,1)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (12, @SLURRYMAXRATE, 1, @MANUREAPPLICATIONLIMIT, N'This application will take you over the maximum application rate for slurry between the end of the closed spreading period and the end of February', N'The Nitrate Vulnerable Zone (NVZ) rules state you must not spread more than 30 cubic metres per hectare of slurry in a single application from the end of the closed spreading period until the end of February.', N'It is an offence to breach the Nitrate Vulnerable Zone rules, and you should consider reducing the application rate of slurry.',81,1)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (13, @POULTRYMANUREMAXAPPLICATIONRATE, 1, @MANUREAPPLICATIONLIMIT, N'This application will take you over the maximum application rate for poultry manure between the end of the closed spreading period and the end of February', N'The Nitrate Vulnerable Zone (NVZ) rules state you must not spread more than 8 tonnes per hectare of poultry manure in a single application from the end of the closed spreading period until the end of February.', N'It is an offence to breach the Nitrate Vulnerable Zone rules, and you should consider reducing the application rate of poultry manure.',81,1)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (14, @ALLOWWEEKSBETWEENSLURRYPOULTRYAPPLICATIONS, 1, @MANUREAPPLICATIONLIMIT, N'You must allow at least 3 weeks between applications from the end of the closed spreading period to the end of February', N'The Nitrate Vulnerable Zone (NVZ) rules state that, between the end of the closed spreading period and the end of February, you must allow at least 3 weeks between each individual application of slurry or poultry manure.', N'It is an offence to breach the Nitrate Vulnerable Zone rules, and you should consider allowing more time between applications.',1,1)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (15, @NITROFERTCLOSEDPERIOD, 1, @HEADER_FERT, @DATEENTEREDINSIDECLOSEDPERIODFERTILISER, NULL, @NVZ_OFFENCE_DATE, 5, 2)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (16, N'INORGNMAXRATE', 1, @HEADER_FERT, @RATEFORINORGANICNITROGENFERTILISERTOTHISCROPDURINGTHECLOSEDPERIOD, N'The Nitrate Vulnerable Zone (NVZ) rules state that the application rate of inorganic nitrogen fertiliser to this crop between {0} and {1} must not exceed {2}kg of nitrogen per hectare.', @NVZ_OFFENCE_FERT,51,2)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (17, @INORGNMAXRATEBRASSICA, 1, @HEADER_FERT, @RATEFORINORGANICNITROGENFERTILISERTOTHISCROPDURINGTHECLOSEDPERIOD, N'The Nitrate Vulnerable Zone (NVZ) rules state that the application rate of inorganic nitrogen fertiliser on brassica crops between {0} and {1} must not exceed 100kg of nitrogen per hectare and that no more than 50kg of nitrogen per hectare can be applied every 4 weeks, up to the date on which you harvest the crop.', @NVZ_OFFENCE_FERT, 51, 2)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (18, N'INORGNMAXRATEOSR', 1, @HEADER_FERT, @RATEFORINORGANICNITROGENFERTILISERTOTHISCROPDURINGTHECLOSEDPERIOD, N'The Nitrate Vulnerable Zone (NVZ) rules state that the application rate of inorganic nitrogen fertiliser on winter oilseed rape between {0} and end of October must not exceed 30kg of nitrogen per hectare.', @NVZ_OFFENCE_FERT, 51, 2)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (19, @INORGNMAXRATEGRASS, 1, @HEADER_FERT, @RATEFORINORGANICNITROGENFERTILISERTOTHISCROPDURINGTHECLOSEDPERIOD, N'The Nitrate Vulnerable Zone (NVZ) rules state that the application rate of inorganic nitrogen fertiliser on grass between {0} and end of October must not exceed 80kg of nitrogen per hectare, and that no more than 40kg of nitrogen per hectare can be applied at any one time.', @NVZ_OFFENCE_FERT,51,2)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (20, @INORGFERTDATEONLY, 1, @HEADER_FERT, @DATEENTEREDINSIDECLOSEDPERIODFERTILISER, NULL, N'It is an offence to breach the Nitrate Vulnerable Zone rules, and you should consider changing your application date.', 5, 2)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (21, @ORGANICMANURENFIELDLIMITCOMPOSTPAS, 1, @GREENCOMPOSTAPPLIEDSTANDARD, @GREENCOMPOSTAPPLIEDSTANDARD, N'The Nitrate Vulnerable Zone (NVZ) rules state that green compost or green/food compost may only be applied at a rate greater than 250 kg of total nitrogen per hectare in any 12 month period provided that it has been produced in accordance with the standards set out in PAS 100 (Specification for composted material) and does not contain livestock manure.'
    ,N'The maximum application rate for PAS 100 certified green or green/food compost is 500 kg of total nitrogen per hectare any any 2-year period, or 1000 kg of total nitrogen per hectare in any 4-year period if applied as a mulch to orchard land.',0,1)

    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (22, @ORGANICMANURENFIELDLIMIT, 2, N'Field application limit for organic nitrogen', N'This application will take you over the field application limit for organic nitrogen', N'The Nitrate Vulnerable Zone (NVZ) rules state that the total amount of nitrogen from all organic manures you apply in any 12 month period on any single hectare of your land must not exceed 250kg.', @NVZ_OFFENCE_COMMON,0, 1)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (23, @ORGANICMANURENFIELDLIMITCOMPOST, 2, N'Field application limit for green compost', N'This application will take you over the field application limit for green compost', N'The Nitrate Vulnerable Zone (NVZ) rules state that the total amount of nitrogen from all green and green/food compost and other organic manures you apply in any 2-year period on any single hectare of your land must not exceed 500kg.', @NVZ_OFFENCE_COMMON,0,1)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (24, @ORGANICMANURENFIELDLIMITCOMPOSTPAS, 2, @GREENCOMPOSTAPPLIEDSTANDARD, N'The green compost or green/food compost applied must be produced in accordance with the standards set out in PAS 100 and must not contain livestock manure', N'The Nitrate Vulnerable Zone (NVZ) rules state that green compost or green/food compost may only be applied at a rate greater than 250 kg of total nitrogen per hectare in any 12 month period provided that it has been produced in accordance with the standards set out in PAS 100 (Specification for composted material) and does not contain livestock manure.'
    ,N'The maximum application rate for PAS 100 certified green or green/food compost is 500 kg of total nitrogen per hectare any 2-year period.', 0,1)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (25, @HIGHNORGANICMANURECLOSEDPERIOD, 2, N'Closed period for the application of high readily available nitrogen organic manure', @APPLICATIONDATEINSIDE_CLOSEDPERIOD, 'This Nitrate Vulnerable Zone rules require that organic manures with a high available N content must not be spread during defined closed periods.', @NVZ_OFFENCE_DATE,1,1)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (26, N'SLURRY4WEEKPRIORTOCLOSEDPERIODSTART', 2, N'Manure application limit in the four week period prior to the start of the closed spreading period for high readily available nitrogen organic manures', N'This application will take you over the maximum application rate for high readily available nitrogen organic manure in the four week period prior to the start of the closed spreading period for applying high readily available nitrogen organic manure', N'The Nitrate Vulnerable Zone (NVZ) rules state you must not spread more than 30 cubic meters per hectare of high readily available nitrogen organic manure in the four week period prior to the start of the closed spreading period for applying high readily available nitrogen organic manure.', @ITISANOFFENCETOBREACHTHE_NITRATEVULNERABLEZONERULES,81,1)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (27, N'POULTRY4WEEKPRIORTOCLOSEDPERIODSTART', 2, N'Manure application limit in the four week period prior to the start of the closed spreading period for high readily available nitrogen organic manures', N'This application will take you over the maximum application rate for poultry manure in the four week period prior to the start of the closed spreading period for applying high readily available nitrogen organic manure', N'The Nitrate Vulnerable Zone (NVZ) rules state you must not spread more than 5 tonnes per hectare of poultry manure in the four week period prior to the start of the closed spreading period for applying high readily available nitrogen organic manure.', N'It is an offence to breach the Nitrate Vulnerable Zone rules, and you should consider reducing the application rate of poultry manure.',81,1)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (28, @SLURRYMAXRATE, 2, N'Manure application limit between the end of the closed spreading period and the 14 February', N'This application will take you over the maximum application rate for high readily available nitrogen organic manure between the end of the closed spreading period for applying high readily available nitrogen organic manure and the 14th February', N'The Nitrate Vulnerable Zone (NVZ) rules state you must not spread more than 30 cubic meters per hectare of high readily available nitrogen organic manure between the end of the closed spreading period for applying high readily available nitrogen organic manure and the 14th February.', @ITISANOFFENCETOBREACHTHE_NITRATEVULNERABLEZONERULES,81,1)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (29, @POULTRYMANUREMAXAPPLICATIONRATE, 2, N'Manure application limit between the end of the closed spreading period and the 14 February', N'This application will take you over the maximum application rate for poultry manure between the end of the closed spreading period for applying high readily available nitrogen organic manure and the 14th February', N'The Nitrate Vulnerable Zone (NVZ) rules state you must not spread more than 5 tonnes per hectare of poultry manure between the end of the closed spreading period for applying high readily available nitrogen organic manure and the 14th February.', @ITISANOFFENCETOBREACHTHE_NITRATEVULNERABLEZONERULES,81,1)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (30, @ALLOWWEEKSBETWEENSLURRYPOULTRYAPPLICATIONS, 2, N'Requirement to leave a 3 week period between each application of livestock manure.', N'You must leave a period of at least 3 weeks between each application of livestock manure', N'The Nitrate Vulnerable Zone (NVZ) rules state that you must allow at least 3 weeks between each individual application of livestock manure to an area on the farm.', N'It is an offence to breach the Nitrate Vulnerable Zone rules, and you should consider allowing more time between applications of livestock manure.',1,1)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (31, @NITROFERTCLOSEDPERIOD, 2, @CLOSEDPERIODMANUFACTUREDNITROGEN, @DATEENTEREDINSIDECLOSEDPERIODFERTILISER, NULL, @NVZ_OFFENCE_DATE, 5, 2)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (32, N'INORGNMAXRATERESIDUEGROUP', 2, @CLOSEDPERIODMANUFACTUREDNITROGEN, @MAXIMUMAPPLICATIONRATEFORINORGANICNITROGENFERTILISER, N'The Nitrate Vulnerable Zone (NVZ) rules state that the application rate of inorganic nitrogen fertiliser in the closed spreading period to winter oilseed rape grown following a Nitrogen residue {0} crop must not exceed {1}kg of nitrogen per hectare.', @NVZ_OFFENCE_FERT,51,2)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (33, N'INORGNMAXRATERESIDUEGROUP4TO6', 2, @DATEENTEREDINSIDECLOSEDPERIODFERTILISER, @MAXIMUMAPPLICATIONRATEFORINORGANICNITROGENFERTILISER, N'The Nitrate Vulnerable Zone (NVZ) rules state that you must not apply any inorganic nitrogen fertiliser in the closed spreading period to winter oilseed rape in Nitrogen residue group 4, 5 and 6.', @NVZ_OFFENCE_FERT,51,2)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (34, @INORGNMAXRATEBRASSICA, 2, @CLOSEDPERIODMANUFACTUREDNITROGEN, @MAXIMUMAPPLICATIONRATEFORINORGANICNITROGENFERTILISER, N'The Nitrate Vulnerable Zone (NVZ) rules state that the application rate of inorganic nitrogen fertiliser in the closed spreading period to brassica crops must not exceed 100kg of nitrogen per hectare.', @NVZ_OFFENCE_FERT, 51, 2)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (35, @NMAXLIMIT, 2,N'N-max limit', @NMAXPARA1FORENGLANDANDSCOTLAND,@NMAXPARA2FORENGLANDANDSCOTLAND, N'It is an offence to breach the Nitrate Vulnerable Zone rules, and you should consider reducing the amount inorganic fertiliser nitrogen and crop-available nitrogen from organic manures you apply.',6,0)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (36, N'RANMANUREJULYTOSEP', 2, N'Requirement not to apply high readily available nitrogen organic manures to bare fields or stubble ground between 1 July and 30 September unless a crop is sown.', N'The application date you entered is within the period when you are  not permitted to apply high readily available nitrogen organic manure to bare fields or stubble unless a crop is sown within 6 weeks of application', N'The Nitrate Vulnerable Zone (NVZ) rules state that high readily available nitrogen organic manure can only be applied to bare ground or stubble from 01 July to 30 September if a crop is planted within 6 weeks of the manure application.', NULL,1,1)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (37, @ORGANICMANURENFIELDLIMIT, 3, N'The individual hectare limit for spreading organic manure', N'This application will take you over the individual hectare limit for spreading of organic manure', N'The Water Resources (Control of Agricultural Pollution) Regulations 2021 (Wales) apply a limit of 250kg of total nitrogen per individual hectare to the spreading of organic manure in any 12 month rolling period.', @WATER_OFFENCE_COMMON,0,1)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (38, @ORGANICMANURENFIELDLIMITCOMPOST, 3, N'The individual hectare limit for spreading certified green/food compost', N'This application will take you over the individual hectare limit for spreading certified green and green/food compost', N'The Water Resources (Control of Agricultural Pollution) Regulations 2021 (Wales) apply a limit of 500kg of total nitrogen per individual hectare to the spreading of certified green and green/food compost in any rolling two year period.', @WATER_OFFENCE_COMMON,0,1)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (39, N'ORGANICMANURENFIELDLIMITCOMPOSTMULCH', 3, N'The individual hectare limit for spreading certified green/food compost applied as a mulch to orchard land', N'This application will take you over the individual hectare limit for spreading certified green and green/food compost as a mulch to orchard land', N'The Water Resources (Control of Agricultural Pollution) Regulations 2021 (Wales) apply a limit of 1000kg of total nitrogen per individual hectare to the spreading of certified green and green/food compost to orchard land in any rolling four year period.', @WATER_OFFENCE_COMMON,0,1)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (40, @NMAXLIMIT, 3, N'N-max limit', N'This application may take you over the maximum nitrogen limit for this crop', N'The Water Resources Regulations include a limit on the average amount of inorganic fertiliser nitrogen and crop-available nitrogen in organic manure that you can apply to most crops each year - this is known as the maximum nitrogen limit.'
    + CHAR(13) + CHAR(10) +
N'The maximum nitrogen limit for {0} is {1}kg of nitrogen per hectare. This limit can be increased for individual fields under certain circumstances. The adjusted N-max limit for this field is {2}kg of nitrogen per hectare.'
+ CHAR(13) + CHAR(10) +
N'You can apply more than the adjusted limit to a field, if you apply less to another field growing this crop type, and you comply with the adjusted maximum nitrogen limit averaged across all fields growing this crop type on the farm.'
+ CHAR(13) + CHAR(10) +
N'You can check your compliance with the maximum nitrogen limit for all fields growing this crop by producing a maximum nitrogen limit report.', N'It is an offence to breach the Water Resources Regulations, and you should consider reducing the amount inorganic fertiliser nitrogen and crop-available nitrogen from organic manures you apply.',6,0)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (41, @HIGHNORGANICMANURECLOSEDPERIOD, 3, N'Closed spreading period for the application of high readily available nitrogen organic manures', N'The application date you entered is inside your closed spreading period for applying manure with a high readily available nitrogen content', NULL, N'It is an offence to breach the Water Resources (Control of Agricultural Pollution) Regulations 2021 (Wales), and you should consider applying outside the closed spreading period. Before spreading fertiliser, a field inspection should be carried out to consider the risk of causing pollution or damage to the soil.',1,1)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (42, N'HIGHNORGANICMANURECLOSEDPERIODORGANICFARM', 3, N'Closed spreading period for the application of high readily available nitrogen organic manures on a registered organic farm', N'The application date you entered is inside your closed spreading period for applying manure with a high readily available nitrogen content', NULL, N'It is an offence to breach the Water Resources (Control of Agricultural Pollution) Regulations 2021 (Wales), and you should consider applying outside the closed spreading period. Before spreading organic manure, a field inspection should be carried out to consider the risk of causing pollution or damage to the soil.',1,1)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (43, N'HIGHNORGANICMANUREMAXRATE', 3, N'Closed spreading period for the application of high readily available nitrogen organic manures on a registered organic farm', @APPLICATIONTAKEYOUOVERMAXIMUMAPPLICATIONRATEDURINGCLOSEDPERIOD, N'The Water Resources (Control of Agricultural Pollution) Regulations 2021 (Wales) state that the application rate of high readily available nitrogen manures on this crop type between the start of the closed spreading period and the end of February must not exceed 150kg of total nitrogen per hectare.', N'It is an offence to breach the Water Resources (Control of Agricultural Pollution) Regulations 2021 (Wales), and you should consider reducing the application rate of high readily available nitrogen organic manure.',8,1)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (44, @SLURRYMAXRATE, 3, @MANUREAPPLICATIONLIMIT, N'This application will take you over the maximum application rate for slurry between the end of the closed spreading period and the end of February', N'The Water Resources (Control of Agricultural Pollution) Regulations 2021 (Wales) state you must not spread more than 30 cubic metres per hectare of slurry in a single application from the end of the closed spreading period until the end of February.', N'It is an offence to breach the Water Resources (Control of Agricultural Pollution) Regulations 2021 (Wales), and you should consider reducing the application rate of slurry.',81,1)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (45, @POULTRYMANUREMAXAPPLICATIONRATE, 3, @MANUREAPPLICATIONLIMIT, N'This application will take you over the maximum application rate for poultry manure between the end of the closed spreading period and the end of February', N'The Water Resources (Control of Agricultural Pollution) Regulations 2021 (Wales) state you must not spread more than 8 tonnes per hectare of poultry manure in a single application from the end of the closed spreading period until the end of February.', N'It is an offence to breach the Water Resources (Control of Agricultural Pollution) Regulations 2021 (Wales), and you should consider reducing the application rate of poultry manure.',81,1)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (46, @ALLOWWEEKSBETWEENSLURRYPOULTRYAPPLICATIONS, 3, @MANUREAPPLICATIONLIMIT, N'You must allow at least 3 weeks between applications from the end of the closed spreading period to the end of February', N'The Water Resources (Control of Agricultural Pollution) Regulations 2021 (Wales) state that, between the end of the closed spreading period and the end of February, you must allow at least 3 weeks between each individual application of slurry or poultry manure.', N'It is an offence to breach the Water Resources (Control of Agricultural Pollution) Regulations 2021 (Wales), and you should consider allowing more time between applications.',1,1)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (47, @NITROFERTCLOSEDPERIOD, 3, @CLOSEDPERIODFORINORGANICNITROGENFERTILISER, @DATEENTEREDINSIDECLOSEDPERIODFERTILISER, NULL, N'It is an offence to breach the Water Resources (Control of Agricultural Pollution) Regulations 2021 (Wales), and you should consider applying outside the closed spreading period. Before spreading fertiliser, a field inspection should be carried out to consider the risk of causing pollution or damage to the soil.', 5, 2)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (48, N'INORGNMAXRATE', 3, @CLOSEDPERIODFORINORGANICNITROGENFERTILISER, @RATEFORINORGANICNITROGENFERTILISERTOTHISCROPDURINGTHECLOSEDPERIOD, NULL, @WATER_OFFENCE_RATE, 51, 2)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (49, @INORGNMAXRATEBRASSICA, 3, @CLOSEDPERIODFORINORGANICNITROGENFERTILISER, @RATEFORINORGANICNITROGENFERTILISERTOTHISCROPDURINGTHECLOSEDPERIOD, N'The Water Resources (Control of Agricultural Pollution) Regulations 2021 (Wales) state that the application rate of inorganic nitrogen fertiliser on brassica crops between {0} and {1} must not exceed 100kg of nitrogen per hectare, and that no more than 50kg of nitrogen per hectare can be applied every 4 weeks, up to the date on which you harvest the crop.', @WATER_OFFENCE_RATE, 51, 2)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (50, N'INORGNMAXRATEOSR', 3, @CLOSEDPERIODFORINORGANICNITROGENFERTILISER, @RATEFORINORGANICNITROGENFERTILISERTOTHISCROPDURINGTHECLOSEDPERIOD, N'The Water Resources (Control of Agricultural Pollution) Regulations 2021 (Wales) state that the application rate of inorganic nitrogen fertiliser on winter oilseed rape between {0} and end of October must not exceed 30kg of nitrogen per hectare.', @WATER_OFFENCE_RATE, 51, 2)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (51, @INORGNMAXRATEGRASS, 3, @CLOSEDPERIODFORINORGANICNITROGENFERTILISER, @RATEFORINORGANICNITROGENFERTILISERTOTHISCROPDURINGTHECLOSEDPERIOD, N'The Water Resources (Control of Agricultural Pollution) Regulations 2021 (Wales) state that the application rate of inorganic nitrogen fertiliser on grass between {0} and end of October must not exceed 80kg of nitrogen per hectare, and that no more than 40kg of nitrogen per hectare can be applied at any one time.', @WATER_OFFENCE_RATE,51,2)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (52, @INORGFERTDATEONLY, 3, @CLOSEDPERIODFORINORGANICNITROGENFERTILISER, @DATEENTEREDINSIDECLOSEDPERIODFERTILISER, NULL, N'It is an offence to breach the Water Resources (Control of Agricultural Pollution) Regulations 2021 (Wales), and you should consider changing your application date.', 5, 2)
    INSERT [dbo].[Warnings] ([ID], [WarningKey], [CountryID], [Header], [Para1], [Para2], [Para3], [WarningCodeID], [WarningLevelID]) VALUES (53, @ORGANICMANURENFIELDLIMITCOMPOSTPAS, 3, @GREENCOMPOSTAPPLIEDSTANDARD, @GREENCOMPOSTAPPLIEDSTANDARD, N'The Water Resources Regulations state that green compost or green/food compost may only be applied at a rate greater than 250 kg of total nitrogen per hectare in any 12 month period provided that it has been produced in accordance with the standards set out in PAS 100 (Specification for composted material) and does not contain livestock manure.'
    ,N'The maximum application rate for PAS 100 certified green or green/food compost is 500 kg of total nitrogen per hectare any any 2-year period, or 1000 kg of total nitrogen per hectare in any 4-year period if applied as a mulch to orchard land.',0,1)
    SET IDENTITY_INSERT [dbo].[Warnings] OFF
END
GO

IF EXISTS (SELECT 1 FROM [dbo].[Warnings])
BEGIN
    DECLARE @GREENCOMPOSTAPPLIEDSTANDARD NVARCHAR(MAX) = N'The green compost or green/food compost applied must be produced in accordance with the standards set out in PAS 100 (Specification for composted material) and must not contain livestock manure';

    UPDATE [Warnings] SET [Header] = @GREENCOMPOSTAPPLIEDSTANDARD, [Para1] = @GREENCOMPOSTAPPLIEDSTANDARD, [Para2] = N'The Nitrate Vulnerable Zone (NVZ) rules state that green compost or green/food compost may only be applied at a rate greater than 250 kg of total nitrogen per hectare in any 12 month period provided that it has been produced in accordance with the standards set out in PAS 100 (Specification for composted material) and does not contain livestock manure.' WHERE [ID] = 21
    UPDATE [Warnings] SET [Header] = @GREENCOMPOSTAPPLIEDSTANDARD, [Para1] = N'The green compost or green/food compost applied must be produced in accordance with the standards set out in PAS 100 and must not contain livestock manure', [Para2] = N'The Nitrate Vulnerable Zone (NVZ) rules state that green compost or green/food compost may only be applied at a rate greater than 250 kg of total nitrogen per hectare in any 12 month period provided that it has been produced in accordance with the standards set out in PAS 100 (Specification for composted material) and does not contain livestock manure.' WHERE [ID] = 24
    UPDATE [Warnings] SET [Header] = @GREENCOMPOSTAPPLIEDSTANDARD, [Para1] = @GREENCOMPOSTAPPLIEDSTANDARD, [Para2] = N'The Water Resources Regulations state that green compost or green/food compost may only be applied at a rate greater than 250 kg of total nitrogen per hectare in any 12 month period provided that it has been produced in accordance with the standards set out in PAS 100 (Specification for composted material) and does not contain livestock manure.' WHERE [ID] = 53
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[PscIndexes])
BEGIN
    SET IDENTITY_INSERT [dbo].[PscIndexes] ON
    INSERT INTO [PscIndexes] (ID,[Name]) values(1,'PSC Index 1')
    INSERT INTO [PscIndexes] (ID,[Name]) values(2,'PSC Index 2')
    INSERT INTO [PscIndexes] (ID,[Name]) values(3,'PSC Index 3')
    SET IDENTITY_INSERT [dbo].[PscIndexes] OFF
END

IF EXISTS (SELECT 1 FROM [dbo].[PscIndexes])
BEGIN
    UPDATE [PscIndexes] SET [Name] = 'PSC Index 1' WHERE ID = 1
    UPDATE [PscIndexes] SET [Name] = 'PSC Index 2' WHERE ID = 2
    UPDATE [PscIndexes] SET [Name] = 'PSC Index 3' WHERE ID = 3
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ScotlandNMaxValues])
BEGIN
    INSERT INTO [ScotlandNMaxValues] ([CropTypeID],[SoilTypeID],[ResidueGroup1],[ResidueGroup2],[ResidueGroup3],[ResidueGroup4],[ResidueGroup5],[ResidueGroup6]) VALUES
    (0,10,220,210,200,180,150,110),
    (0,11,220,210,200,180,150,110),
    (0,12,200,190,180,160,130,90),
    (0,13,200,190,180,160,130,90),
    (0,14,140,130,120,100,70,30),
    (0,15,80,70,60,40,10,0),

    (1,10,200,190,180,170,140,100),
    (1,11,200,190,180,170,140,100),
    (1,12,180,170,160,140,110,70),
    (1,13,180,170,160,140,110,70),
    (1,14,120,110,100,80,50,10),
    (1,15,80,70,60,40,10,0),

    (52,10,200,190,180,170,140,100),
    (52,11,200,190,180,170,140,100),
    (52,12,180,170,160,140,110,70),
    (52,13,180,170,160,140,110,70),
    (52,14,120,110,100,80,50,10),
    (52,15,80,70,60,40,10,0),

    (53,10,220,210,200,180,150,110),
    (53,11,220,210,200,180,150,110),
    (53,12,200,190,180,160,130,90),
    (53,13,200,190,180,160,130,90),
    (53,14,140,130,120,100,70,30),
    (53,15,80,70,60,40,10,0),

    (2,10,170,160,150,130,100,60),
    (2,11,170,160,150,130,100,60),
    (2,12,150,140,130,110,80,40),
    (2,13,150,140,130,110,80,40),
    (2,14,100,90,80,60,30,0),
    (2,15,70,60,50,30,0,0),

    (51,10,170,160,150,130,100,60),
    (51,11,170,160,150,130,100,60),
    (51,12,150,140,130,110,80,40),
    (51,13,150,140,130,110,80,40),
    (51,14,100,90,80,60,30,0),
    (51,15,70,60,50,30,0,0),

    (174,10,170,160,150,130,100,60),
    (174,11,170,160,150,130,100,60),
    (174,12,150,140,130,110,80,40),
    (174,13,150,140,130,110,80,40),
    (174,14,100,90,80,60,30,0),
    (174,15,70,60,50,30,0,0),

    (3,10,150,140,130,110,80,40),
    (3,11,150,140,130,110,80,40),
    (3,12,130,120,110,90,60,20),
    (3,13,130,120,110,90,60,20),
    (3,14,80,70,60,40,10,0),
    (3,15,50,40,30,10,0,0),

    (50,10,150,140,130,110,80,40),
    (50,11,150,140,130,110,80,40),
    (50,12,130,120,110,90,60,20),
    (50,13,130,120,110,90,60,20),
    (50,14,80,70,60,40,10,0),
    (50,15,50,40,30,10,0,0),

    (171,10,150,140,130,110,80,40),
    (171,11,150,140,130,110,80,40),
    (171,12,130,120,110,90,60,20),
    (171,13,130,120,110,90,60,20),
    (171,14,80,70,60,40,10,0),
    (171,15,50,40,30,10,0,0),

    (4,10,200,190,180,170,140,100),
    (4,11,200,190,180,170,140,100),
    (4,12,180,170,160,140,110,70),
    (4,13,180,170,160,140,110,70),
    (4,14,120,110,100,80,50,10),
    (4,15,80,70,60,40,10,0),

    (57,10,200,190,180,170,140,100),
    (57,11,200,190,180,170,140,100),
    (57,12,180,170,160,140,110,70),
    (57,13,180,170,160,140,110,70),
    (57,14,120,110,100,80,50,10),
    (57,15,80,70,60,40,10,0),

    (5,10,120,110,100,80,50,20),
    (5,11,120,110,100,80,50,20),
    (5,12,100,90,80,60,30,20),
    (5,13,100,90,80,60,30,20),
    (5,14,50,40,30,20,20,0),
    (5,15,20,20,20,0,0,0),

    (54,10,120,110,100,80,50,20),
    (54,11,120,110,100,80,50,20),
    (54,12,100,90,80,60,30,20),
    (54,13,100,90,80,60,30,20),
    (54,14,50,40,30,20,20,0),
    (54,15,20,20,20,0,0,0),

    (172,10,120,110,100,80,50,20),
    (172,11,120,110,100,80,50,20),
    (172,12,100,90,80,60,30,20),
    (172,13,100,90,80,60,30,20),
    (172,14,50,40,30,20,20,0),
    (172,15,20,20,20,0,0,0),

    (160,10,245,235,225,205,175,135),
    (160,11,245,235,225,205,175,135),
    (160,12,225,215,205,185,155,115),
    (160,13,225,215,205,185,155,115),
    (160,14,175,165,155,145,135,115),
    (160,15,145,135,125,115,105,115),

    (161,10,245,235,225,205,175,135),
    (161,11,245,235,225,205,175,135),
    (161,12,225,215,205,185,155,115),
    (161,13,225,215,205,185,155,115),
    (161,14,175,165,155,145,135,115),
    (161,15,145,135,125,115,105,115),

    (162,10,245,235,225,205,175,135),
    (162,11,245,235,225,205,175,135),
    (162,12,225,215,205,185,155,115),
    (162,13,225,215,205,185,155,115),
    (162,14,175,165,155,145,135,115),
    (162,15,145,135,125,115,105,115),

    (163,10,245,235,225,205,175,135),
    (163,11,245,235,225,205,175,135),
    (163,12,225,215,205,185,155,115),
    (163,13,225,215,205,185,155,115),
    (163,14,175,165,155,145,135,115),
    (163,15,145,135,125,115,105,115),

    (20,-1,30,20,10,0,0,0),

    (20,10,200,190,180,140,110,70),
    (20,11,200,190,180,140,110,70),
    (20,12,200,190,180,140,110,70),
    (20,13,200,190,180,140,110,70),
    (20,14,120,110,100,80,50,10),
    (20,15,80,70,60,40,0,0),

    (7,10,120,110,100,80,50,20),
    (7,11,120,110,100,80,50,20),
    (7,12,100,90,70,50,20,20),
    (7,13,100,90,70,50,20,20),
    (7,14,50,40,30,20,20,0),
    (7,15,20,20,20,0,0,0),

    (55,10,120,110,100,80,50,20),
    (55,11,120,110,100,80,50,20),
    (55,12,100,90,70,50,20,20),
    (55,13,100,90,70,50,20,20),
    (55,14,50,40,30,20,20,0),
    (55,15,20,20,20,0,0,0),

    (199,10,120,110,100,80,50,20),
    (199,11,120,110,100,80,50,20),
    (199,12,100,90,70,50,20,20),
    (199,13,100,90,70,50,20,20),
    (199,14,50,40,30,20,20,0),
    (199,15,20,20,20,0,0,0),

    (9,10,140,130,120,100,70,40),
    (9,11,140,130,120,100,70,40),
    (9,12,120,110,90,70,40,40),
    (9,13,120,110,90,70,40,40),
    (9,14,70,60,50,40,40,20),
    (9,15,40,40,40,20,20,20),

    (56,10,140,130,120,100,70,40),
    (56,11,140,130,120,100,70,40),
    (56,12,120,110,90,70,40,40),
    (56,13,120,110,90,70,40,40),
    (56,14,70,60,50,40,40,20),
    (56,15,40,40,40,20,20,20),

    (173,10,140,130,120,100,70,40),
    (173,11,140,130,120,100,70,40),
    (173,12,120,110,90,70,40,40),
    (173,13,120,110,90,70,40,40),
    (173,14,70,60,50,40,40,20),
    (173,15,40,40,40,20,20,20);
END
  
IF NOT EXISTS (SELECT 1 FROM [dbo].[ScotlandGrassNMaxValues])
BEGIN
    -- Grass or grass with low clover / SwardManagementID 1
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 1, 1, 270, 260, 250, 240, 230)  -- G
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 1, 2, 270, 260, 250, 240, 230)  -- GG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 1, 3, 270, 260, 250, 240, 230)  -- GGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 1, 4, 270, 260, 250, 240, 230)  -- GGGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 1, 5, 270, 260, 250, 240, 230)  -- GGGGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 1, 6, 270, 260, 250, 240, 230)  -- GGGGGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 1, 47, 270, 260, 250, 240, 230)  -- EG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 1, 48, 270, 260, 250, 240, 230)  -- EGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 1, 49, 270, 260, 250, 240, 230)  -- EGGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 1, 50, 270, 260, 250, 240, 230)  -- EGGGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 1, 51, 270, 260, 250, 240, 230)  -- EGGGGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 1, 52, 270, 260, 250, 240, 230)  -- EGGGGGG

    -- Grass or grass with low clover / SwardManagementID 2
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 2, 8, 280, 270, 260, 250, 240)  -- S
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 2, 9, 310, 300, 290, 280, 270)  -- SS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 2, 10, 310, 300, 290, 280, 270)  -- SSS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 2, 11, 310, 300, 290, 280, 270)  -- SSSS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 2, 54, 280, 270, 260, 250, 240)  -- ES
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 2, 55, 310, 300, 290, 280, 270)  -- ESS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 2, 56, 310, 300, 290, 280, 270)  -- ESSS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 2, 57, 310, 300, 290, 280, 270)  -- ESSSS

    -- Grass or grass with low clover / SwardManagementID 3
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 3, 12, 220, 210, 200, 190, 180)  -- H
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 3, 13, 220, 210, 200, 190, 180)  -- HH
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 3, 58, 220, 210, 200, 190, 180)  -- EH
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 3, 59, 220, 210, 200, 190, 180)  -- EHH

    -- Grass or grass with low clover / SwardManagementID 4
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 4, 14, 280, 270, 260, 250, 240)   -- SG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 4, 15, 280, 270, 260, 250, 240)   -- SGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 4, 16, 280, 270, 260, 250, 240)   -- SGGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 4, 17, 280, 270, 260, 250, 240)   -- SGGGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 4, 18, 280, 270, 260, 250, 240)   -- GS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 4, 19, 280, 270, 260, 250, 240)   -- GSG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 4, 20, 280, 270, 260, 250, 240)   -- GSGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 4, 21, 280, 270, 260, 250, 240)   -- GSGGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 4, 22, 280, 270, 260, 250, 240)   -- GGS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 4, 23, 280, 270, 260, 250, 240)   -- GGSG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 4, 24, 280, 270, 260, 250, 240)   -- GGSGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 4, 25, 280, 270, 260, 250, 240)   -- GGGS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 4, 26, 280, 270, 260, 250, 240)   -- GGGSG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 4, 27, 310, 300, 290, 280, 270)   -- SSG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 4, 28, 310, 300, 290, 280, 270)   -- SSGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 4, 29, 310, 300, 290, 280, 270)   -- GSS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 4, 30, 310, 300, 290, 280, 270)   -- GSSG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 4, 31, 310, 300, 290, 280, 270)   -- GGSS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 4, 32, 310, 300, 290, 280, 270)   -- SSSG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 4, 33, 310, 300, 290, 280, 270)   -- GSSS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 4, 34, 310, 300, 290, 280, 270)   -- SSGS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 4, 35, 310, 300, 290, 280, 270)   -- SGSS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 4, 60, 280, 270, 260, 250, 240)   -- ESG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 4, 61, 280, 270, 260, 250, 240)   -- ESGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 4, 62, 280, 270, 260, 250, 240)   -- ESGGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 4, 63, 280, 270, 260, 250, 240)   -- ESGGGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 4, 64, 280, 270, 260, 250, 240)   -- EGS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 4, 65, 280, 270, 260, 250, 240)   -- EGSG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 4, 66, 280, 270, 260, 250, 240)   -- EGSGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 4, 67, 280, 270, 260, 250, 240)   -- EGSGGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 4, 68, 280, 270, 260, 250, 240)   -- EGGS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 4, 69, 280, 270, 260, 250, 240)   -- EGGSG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 4, 70, 280, 270, 260, 250, 240)   -- EGGSGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 4, 71, 280, 270, 260, 250, 240)   -- EGGGS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 4, 72, 280, 270, 260, 250, 240)   -- EGGGSG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 4, 73, 310, 300, 290, 280, 270)   -- ESSG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 4, 74, 310, 300, 290, 280, 270)   -- ESSGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 4, 75, 310, 300, 290, 280, 270)   -- EGSS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 4, 76, 310, 300, 290, 280, 270)   -- EGSSG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 4, 77, 310, 300, 290, 280, 270)   -- EGGSS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 4, 78, 310, 300, 290, 280, 270)   -- ESSSG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 4, 79, 310, 300, 290, 280, 270)   -- EGSSS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 4, 80, 310, 300, 290, 280, 270)   -- ESSGS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 4, 81, 310, 300, 290, 280, 270)   -- ESGSS

     -- Grass or grass with low clover / SwardManagementID 5
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 5, 36, 220, 210, 200, 190, 180)  -- HG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 5, 37, 220, 210, 200, 190, 180)  -- GH
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 5, 38, 220, 210, 200, 190, 180)  -- HGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 5, 39, 220, 210, 200, 190, 180)  -- GHG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 5, 40, 220, 210, 200, 190, 180)  -- GGH
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 5, 41, 220, 210, 200, 190, 180)  -- HGGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 5, 42, 220, 210, 200, 190, 180)  -- GHGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 5, 43, 220, 210, 200, 190, 180)  -- GGHG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 5, 44, 220, 210, 200, 190, 180)  -- GGGH
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 5, 45, 220, 210, 200, 190, 180)  -- GHH
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 5, 46, 220, 210, 200, 190, 180)  -- HHG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 5, 82, 220, 210, 200, 190, 180)  -- EHG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 5, 83, 220, 210, 200, 190, 180)  -- EGH
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 5, 84, 220, 210, 200, 190, 180)  -- EHGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 5, 85, 220, 210, 200, 190, 180)  -- EGHG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 5, 86, 220, 210, 200, 190, 180)  -- EGGH
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 5, 87, 220, 210, 200, 190, 180)  -- EHGGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 5, 88, 220, 210, 200, 190, 180)  -- EGHGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 5, 89, 220, 210, 200, 190, 180)  -- EGGHG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 5, 90, 220, 210, 200, 190, 180)  -- EGGGH
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 5, 91, 220, 210, 200, 190, 180)  -- EGHH
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (5, 5, 92, 220, 210, 200, 190, 180)  -- EHHG

    -- Grass with high clover / SwardManagementID 1
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 1, 1, 100, 90, 80, 70, 60)   -- G
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 1, 2, 100, 90, 80, 70, 60)   -- GG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 1, 3, 100, 90, 80, 70, 60)   -- GGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 1, 4, 100, 90, 80, 70, 60)   -- GGGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 1, 5, 100, 90, 80, 70, 60)   -- GGGGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 1, 6, 100, 90, 80, 70, 60)   -- GGGGGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 1, 47, 100, 90, 80, 70, 60)   -- EG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 1, 48, 100, 90, 80, 70, 60)   -- EGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 1, 49, 100, 90, 80, 70, 60)   -- EGGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 1, 50, 100, 90, 80, 70, 60)   -- EGGGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 1, 51, 100, 90, 80, 70, 60)   -- EGGGGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 1, 52, 100, 90, 80, 70, 60)   -- EGGGGGG

      -- Grass with high clover / SwardManagementID 2
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 2, 8, 100, 90, 80, 70, 60)    -- S
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 2, 9, 100, 90, 80, 70, 60)    -- SS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 2, 10, 100, 90, 80, 70, 60)    -- SSS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 2, 11, 100, 90, 80, 70, 60)    -- SSSS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 2, 54, 100, 90, 80, 70, 60)    -- ES
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 2, 55, 100, 90, 80, 70, 60)    -- ESS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 2, 56, 100, 90, 80, 70, 60)    -- ESSS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 2, 57, 100, 90, 80, 70, 60)    -- ESSSS

    -- Grass with high clover / SwardManagementID 3
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 3, 12, 100, 90, 80, 70, 60)  -- H
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 3, 13, 100, 90, 80, 70, 60)  -- HH
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 3, 58, 100, 90, 80, 70, 60)  -- EH
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 3, 59, 100, 90, 80, 70, 60)  -- EHH

      -- Grass with high clover / SwardManagementID 4
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 4, 14, 100, 90, 80, 70, 60)   -- SG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 4, 15, 100, 90, 80, 70, 60)   -- SGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 4, 16, 100, 90, 80, 70, 60)   -- SGGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 4, 17, 100, 90, 80, 70, 60)   -- SGGGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 4, 18, 100, 90, 80, 70, 60)   -- GS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 4, 19, 100, 90, 80, 70, 60)   -- GSG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 4, 20, 100, 90, 80, 70, 60)   -- GSGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 4, 21, 100, 90, 80, 70, 60)   -- GSGGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 4, 22, 100, 90, 80, 70, 60)   -- GGS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 4, 23, 100, 90, 80, 70, 60)   -- GGSG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 4, 24, 100, 90, 80, 70, 60)   -- GGSGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 4, 25, 100, 90, 80, 70, 60)   -- GGGS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 4, 26, 100, 90, 80, 70, 60)   -- GGGSG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 4, 27, 100, 90, 80, 70, 60)   -- SSG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 4, 28, 100, 90, 80, 70, 60)   -- SSGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 4, 29, 100, 90, 80, 70, 60)   -- GSS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 4, 30, 100, 90, 80, 70, 60)   -- GSSG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 4, 31, 100, 90, 80, 70, 60)   -- GGSS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 4, 32, 100, 90, 80, 70, 60)   -- SSSG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 4, 33, 100, 90, 80, 70, 60)   -- GSSS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 4, 34, 100, 90, 80, 70, 60)   -- SSGS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 4, 35, 100, 90, 80, 70, 60)   -- SGSS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 4, 60, 100, 90, 80, 70, 60)   -- ESG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 4, 61, 100, 90, 80, 70, 60)   -- ESGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 4, 62, 100, 90, 80, 70, 60)   -- ESGGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 4, 63, 100, 90, 80, 70, 60)   -- ESGGGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 4, 64, 100, 90, 80, 70, 60)   -- EGS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 4, 65, 100, 90, 80, 70, 60)   -- EGSG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 4, 66, 100, 90, 80, 70, 60)   -- EGSGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 4, 67, 100, 90, 80, 70, 60)   -- EGSGGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 4, 68, 100, 90, 80, 70, 60)   -- EGGS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 4, 69, 100, 90, 80, 70, 60)   -- EGGSG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 4, 70, 100, 90, 80, 70, 60)   -- EGGSGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 4, 71, 100, 90, 80, 70, 60)   -- EGGGS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 4, 72, 100, 90, 80, 70, 60)   -- EGGGSG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 4, 73, 100, 90, 80, 70, 60)   -- ESSG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 4, 74, 100, 90, 80, 70, 60)   -- ESSGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 4, 75, 100, 90, 80, 70, 60)   -- EGSS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 4, 76, 100, 90, 80, 70, 60)   -- EGSSG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 4, 77, 100, 90, 80, 70, 60)   -- EGGSS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 4, 78, 100, 90, 80, 70, 60)   -- ESSSG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 4, 79, 100, 90, 80, 70, 60)   -- EGSSS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 4, 80, 100, 90, 80, 70, 60)   -- ESSGS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 4, 81, 100, 90, 80, 70, 60)   -- ESGSS

     -- Grass with high clover / SwardManagementID 5
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 5, 36, 100, 90, 80, 70, 60)   -- HG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 5, 37, 100, 90, 80, 70, 60)   -- GH
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 5, 38, 100, 90, 80, 70, 60)   -- HGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 5, 39, 100, 90, 80, 70, 60)   -- GHG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 5, 40, 100, 90, 80, 70, 60)   -- GGH
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 5, 41, 100, 90, 80, 70, 60)   -- HGGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 5, 42, 100, 90, 80, 70, 60)   -- GHGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 5, 43, 100, 90, 80, 70, 60)   -- GGHG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 5, 44, 100, 90, 80, 70, 60)   -- GGGH
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 5, 45, 100, 90, 80, 70, 60)   -- GHH
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 5, 46, 100, 90, 80, 70, 60)   -- HHG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 5, 82, 100, 90, 80, 70, 60)   -- EHG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 5, 83, 100, 90, 80, 70, 60)   -- EGH
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 5, 84, 100, 90, 80, 70, 60)   -- EHGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 5, 85, 100, 90, 80, 70, 60)   -- EGHG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 5, 86, 100, 90, 80, 70, 60)   -- EGGH
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 5, 87, 100, 90, 80, 70, 60)   -- EHGGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 5, 88, 100, 90, 80, 70, 60)   -- EGHGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 5, 89, 100, 90, 80, 70, 60)   -- EGGHG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 5, 90, 100, 90, 80, 70, 60)   -- EGGGH
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 5, 91, 100, 90, 80, 70, 60)   -- EGHH
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (6, 5, 92, 100, 90, 80, 70, 60)   -- EHHG

    -- Red clover / SwardManagementID 1
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 1, 1, 0, 0, 0, 0, 0)   -- G
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 1, 2, 0, 0, 0, 0, 0)   -- GG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 1, 3, 0, 0, 0, 0, 0)   -- GGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 1, 4, 0, 0, 0, 0, 0)   -- GGGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 1, 5, 0, 0, 0, 0, 0)   -- GGGGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 1, 47, 0, 0, 0, 0, 0)   -- EG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 1, 48, 0, 0, 0, 0, 0)   -- EGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 1, 49, 0, 0, 0, 0, 0)   -- EGGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 1, 50, 0, 0, 0, 0, 0)   -- EGGGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 1, 51, 0, 0, 0, 0, 0)   -- EGGGGG

    -- Red clover / SwardManagementID 2
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 2, 8, 0, 0, 0, 0, 0)  -- S
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 2, 9, 0, 0, 0, 0, 0)  -- SS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 2, 10, 0, 0, 0, 0, 0)  -- SSS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 2, 11, 0, 0, 0, 0, 0)  -- SSSS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 2, 54, 0, 0, 0, 0, 0)  -- ES
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 2, 55, 0, 0, 0, 0, 0)  -- ESS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 2, 56, 0, 0, 0, 0, 0)  -- ESSS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 2, 57, 0, 0, 0, 0, 0)  -- ESSSS

    -- Red clover / SwardManagementID 4
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 4, 14, 0, 0, 0, 0, 0)  -- SG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 4, 15, 0, 0, 0, 0, 0)  -- SGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 4, 16, 0, 0, 0, 0, 0)  -- SGGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 4, 18, 0, 0, 0, 0, 0)  -- GS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 4, 19, 0, 0, 0, 0, 0)  -- GSG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 4, 20, 0, 0, 0, 0, 0)  -- GSGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 4, 27, 0, 0, 0, 0, 0)  -- SSG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 4, 29, 0, 0, 0, 0, 0)  -- GSS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 4, 32, 0, 0, 0, 0, 0)  -- SSSG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 4, 33, 0, 0, 0, 0, 0)  -- GSSS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 4, 34, 0, 0, 0, 0, 0)  -- SSGS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 4, 35, 0, 0, 0, 0, 0)  -- SGSS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 4, 60, 0, 0, 0, 0, 0)  -- ESG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 4, 61, 0, 0, 0, 0, 0)  -- ESGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 4, 62, 0, 0, 0, 0, 0)  -- ESGGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 4, 64, 0, 0, 0, 0, 0)  -- EGS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 4, 65, 0, 0, 0, 0, 0)  -- EGSG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 4, 66, 0, 0, 0, 0, 0)  -- EGSGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 4, 73, 0, 0, 0, 0, 0)  -- ESSG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 4, 75, 0, 0, 0, 0, 0)  -- EGSS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 4, 78, 0, 0, 0, 0, 0)  -- ESSSG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 4, 79, 0, 0, 0, 0, 0)  -- EGSSS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 4, 80, 0, 0, 0, 0, 0)  -- ESSGS
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 4, 81, 0, 0, 0, 0, 0)  -- ESGSS

    -- Red clover / SwardManagementID 5
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 5, 36, 0, 0, 0, 0, 0)  -- HG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 5, 37, 0, 0, 0, 0, 0)  -- GH
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 5, 38, 0, 0, 0, 0, 0)  -- HGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 5, 39, 0, 0, 0, 0, 0)  -- GHG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 5, 82, 0, 0, 0, 0, 0)  -- EHG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 5, 83, 0, 0, 0, 0, 0)  -- EGH
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 5, 84, 0, 0, 0, 0, 0)  -- EHGG
    INSERT [dbo].[ScotlandGrassNMaxValues] ([SwardTypeID], [SwardManagementID], [DefoliationSequenceID], [SiteClass1], [SiteClass2], [SiteClass3], [SiteClass4], [SiteClass5]) VALUES (3, 5, 85, 0, 0, 0, 0, 0)  -- EGHG
END

--11-11-2026
IF EXISTS (
    SELECT 1
    FROM sys.columns
    WHERE Name = N'Year'
      AND Object_ID = Object_ID(N'dbo.NutrientsLoadingManures')
)
AND EXISTS (
    SELECT 1
    FROM [dbo].[NutrientsLoadingManures]
    WHERE [Year] IS NULL
)
BEGIN
    UPDATE [dbo].[NutrientsLoadingManures]
    SET [Year] = YEAR([ManureDate])
    WHERE [Year] IS NULL;

    ALTER TABLE [dbo].[NutrientsLoadingManures]
    ALTER COLUMN [Year] INT NOT NULL;
END


GO -- do not remove this GO