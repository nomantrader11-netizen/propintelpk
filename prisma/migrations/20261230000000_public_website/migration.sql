-- More property types, for Saudi Arabia, the UAE, Pakistan and elsewhere.
ALTER TYPE "PropertyType" ADD VALUE 'HOUSE';
ALTER TYPE "PropertyType" ADD VALUE 'PORTION';
ALTER TYPE "PropertyType" ADD VALUE 'DUPLEX';
ALTER TYPE "PropertyType" ADD VALUE 'ROOM';
ALTER TYPE "PropertyType" ADD VALUE 'FARM_HOUSE';
ALTER TYPE "PropertyType" ADD VALUE 'REST_HOUSE';
ALTER TYPE "PropertyType" ADD VALUE 'RESIDENTIAL_COMPOUND';
ALTER TYPE "PropertyType" ADD VALUE 'SHOWROOM';
ALTER TYPE "PropertyType" ADD VALUE 'SHOPPING_MALL';
ALTER TYPE "PropertyType" ADD VALUE 'HOTEL';
ALTER TYPE "PropertyType" ADD VALUE 'HOTEL_APARTMENT';
ALTER TYPE "PropertyType" ADD VALUE 'FACTORY';
ALTER TYPE "PropertyType" ADD VALUE 'LABOUR_ACCOMMODATION';
ALTER TYPE "PropertyType" ADD VALUE 'AGRICULTURAL_LAND';
ALTER TYPE "PropertyType" ADD VALUE 'OTHER';

-- CreateEnum
CREATE TYPE "ListingPurpose" AS ENUM ('RENT', 'SALE');
CREATE TYPE "ListingPeriod" AS ENUM ('YEAR', 'MONTH', 'DAY');
CREATE TYPE "ListingStatus" AS ENUM ('PENDING', 'LIVE', 'PAUSED', 'REFUSED');

-- AlterTable
ALTER TABLE "Organization" ADD COLUMN "selfRegistered" BOOLEAN NOT NULL DEFAULT false,
ADD COLUMN "listingsTrusted" BOOLEAN NOT NULL DEFAULT false,
ADD COLUMN "storageLimitMb" INTEGER,
ADD COLUMN "aiDailyLimit" INTEGER;

-- CreateTable
CREATE TABLE "SiteSetting" (
    "id" TEXT NOT NULL DEFAULT 'site',
    "signupOpen" BOOLEAN NOT NULL DEFAULT true,
    "contactEmail" TEXT,
    "contactPhone" TEXT,
    "contactWhatsapp" TEXT,
    "contactAddress" TEXT,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "SiteSetting_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Listing" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "propertyId" TEXT NOT NULL,
    "unitId" TEXT,
    "purpose" "ListingPurpose" NOT NULL,
    "status" "ListingStatus" NOT NULL DEFAULT 'PENDING',
    "type" "PropertyType" NOT NULL,
    "title" TEXT NOT NULL,
    "description" TEXT,
    "price" DECIMAL(16,2) NOT NULL,
    "currency" TEXT NOT NULL,
    "period" "ListingPeriod",
    "contactName" TEXT NOT NULL,
    "contactPhone" TEXT,
    "reviewNote" TEXT,
    "reportCount" INTEGER NOT NULL DEFAULT 0,
    "lastReport" TEXT,
    "publishedAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Listing_pkey" PRIMARY KEY ("id"),
    CONSTRAINT "Listing_price_check" CHECK ("price" > 0)
);

-- CreateIndex
CREATE INDEX "Listing_status_publishedAt_idx" ON "Listing"("status", "publishedAt");
CREATE INDEX "Listing_organizationId_idx" ON "Listing"("organizationId");
CREATE INDEX "Listing_propertyId_idx" ON "Listing"("propertyId");
CREATE INDEX "Listing_unitId_idx" ON "Listing"("unitId");

-- AddForeignKey
ALTER TABLE "Listing" ADD CONSTRAINT "Listing_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE "Listing" ADD CONSTRAINT "Listing_propertyId_fkey" FOREIGN KEY ("propertyId") REFERENCES "Property"("id") ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE "Listing" ADD CONSTRAINT "Listing_unitId_fkey" FOREIGN KEY ("unitId") REFERENCES "Unit"("id") ON DELETE CASCADE ON UPDATE CASCADE;
