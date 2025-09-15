/* standardizing date formatt */

/* SELECT SaleDateConverted
FROM dbo.NashvilleHousing

UPDATE NashvilleHousing
SET SaleDateConverted = CONVERT(Date, SaleDate);

ALTER TABLE NashvilleHousing
ADD SaleDateConverted Date
*/

/* populate property address data */

SELECT a.ParcelID, a.PropertyAddress, b.ParcelID, b.PropertyAddress, ISNULL(a.PropertyAddress, b.PropertyAddress)
FROM dbo.NashvilleHousing a
JOIN dbo.NashvilleHousing b
     ON a.ParcelID = b.ParcelID
     AND a.[UniqueID ]<> b.[UniqueID ]
     WHERE a.PropertyAddress IS NULL

UPDATE a
SET PropertyAddress = ISNULL(a.PropertyAddress, b.PropertyAddress)
FROM dbo.NashvilleHousing a
JOIN dbo.NashvilleHousing b
     ON a.ParcelID = b.ParcelID
     AND a.[UniqueID ]<> b.[UniqueID ]
     WHERE a.PropertyAddress IS NULL

/* Breaking out address into individual columns (Address, city, state) */

SELECT PropertyAddress
FROM dbo.NashvilleHousing
-- ORDER BY ParcelID

SELECT 
SUBSTRING(PropertyAddress, 1, CHARINDEX(',', PropertyAddress) -1 ) AS Address
 ,SUBSTRING(PropertyAddress, CHARINDEX(',', PropertyAddress) +1, LEN(PropertyAddress)) AS Address  
FROM dbo.NashvilleHousing


ALTER TABLE NashvilleHousing
ADD PropertySplitAddress NVARCHAR(255)

UPDATE NashvilleHousing
SET PropertySplitAddress = SUBSTRING(PropertyAddress, 1, CHARINDEX(',', PropertyAddress) -1 );

ALTER TABLE NashvilleHousing
ADD PropertySplitCityAddress NVARCHAR(255) 

UPDATE NashvilleHousing
SET PropertySplitCityAddress = SUBSTRING(PropertyAddress, CHARINDEX(',', PropertyAddress) +1, LEN(PropertyAddress));












SELECT OwnerAddress
FROM dbo.NashvilleHousing

SELECT
PARSENAME(REPLACE(OwnerAddress,',', '.'), 3)
,PARSENAME(REPLACE(OwnerAddress,',', '.'), 2)
,PARSENAME(REPLACE(OwnerAddress,',', '.'), 1)
FROM dbo.NashvilleHousing



ALTER TABLE NashvilleHousing
ADD OwnerSplitAddress NVARCHAR(255)

UPDATE NashvilleHousing
SET OwnerSplitAddress = PARSENAME(REPLACE(OwnerAddress,',', '.'), 3);

ALTER TABLE NashvilleHousing
ADD OwnerSplitCity NVARCHAR(255) 

UPDATE NashvilleHousing
SET OwnerSplitCity = PARSENAME(REPLACE(OwnerAddress,',', '.'), 2);


ALTER TABLE NashvilleHousing
ADD OwnerSplitState NVARCHAR(255) 

UPDATE NashvilleHousing
SET OwnerSplitState = PARSENAME(REPLACE(OwnerAddress,',', '.'), 1);

SELECT *
FROM dbo.NashvilleHousing

-- changing 'y' and 'n' to 'yes' and 'no' in 'SoldAsVacant' field

SELECT Distinct(SoldAsVacant)
FROM dbo.NashvilleHousing

SELECT SoldAsVacant,
  CASE WHEN SoldAsVacant = 'Y' THEN 'YES'
       WHEN SoldAsVacant = 'N' THEN 'NO'
       ELSE SoldAsVacant
       END
FROM dbo.NashvilleHousing

--Removing dublicates


;WITH Row_NumCTE AS(
SELECT * 
,ROW_NUMBER() OVER(
PARTITION BY ParcelID,
             PropertyAddress,
             SalePrice,
             SaleDate,
             LegalReference

             ORDER BY
                 UniqueID
) row_num

FROM dbo.NashvilleHousing

)
SELECT *
FROM Row_NumCTE
WHERE row_num > 1
--ORDER BY PropertyAddress

ALTER DATABASE YourDatabaseName  
SET COMPATIBILITY_LEVEL = 160;


  