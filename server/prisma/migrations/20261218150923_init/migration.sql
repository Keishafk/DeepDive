-- CreateEnum
CREATE TYPE "LocationAccuracy" AS ENUM ('EXACT', 'APPROXIMATE', 'REGION');

-- CreateEnum
CREATE TYPE "ResourceSpawnType" AS ENUM ('PICKUP', 'DEPOSIT', 'AREA');

-- CreateEnum
CREATE TYPE "LocationCategory" AS ENUM ('LIFEPOD', 'WRECK', 'LANDMARK', 'OTHER');

-- CreateTable
CREATE TABLE "Biome" (
    "id" SERIAL NOT NULL,
    "name" VARCHAR(100) NOT NULL,
    "description" TEXT,
    "minDepth" INTEGER,
    "maxDepth" INTEGER,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Biome_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Resource" (
    "id" SERIAL NOT NULL,
    "name" VARCHAR(150) NOT NULL,
    "description" TEXT,
    "category" VARCHAR(100) NOT NULL,
    "image" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Resource_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ResourceSpawn" (
    "id" SERIAL NOT NULL,
    "resourceId" INTEGER NOT NULL,
    "biomeId" INTEGER,
    "sourceId" INTEGER,
    "x" DOUBLE PRECISION,
    "y" DOUBLE PRECISION,
    "z" DOUBLE PRECISION,
    "spawnType" "ResourceSpawnType" NOT NULL,
    "accuracy" "LocationAccuracy" NOT NULL,
    "notes" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ResourceSpawn_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Creature" (
    "id" SERIAL NOT NULL,
    "name" VARCHAR(150) NOT NULL,
    "description" TEXT,
    "category" VARCHAR(100) NOT NULL,
    "dangerLevel" VARCHAR(30),
    "behavior" TEXT,
    "image" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Creature_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "CreatureHabitat" (
    "id" SERIAL NOT NULL,
    "creatureId" INTEGER NOT NULL,
    "biomeId" INTEGER,
    "sourceId" INTEGER,
    "x" DOUBLE PRECISION,
    "y" DOUBLE PRECISION,
    "z" DOUBLE PRECISION,
    "minDepth" INTEGER,
    "maxDepth" INTEGER,
    "accuracy" "LocationAccuracy" NOT NULL,
    "notes" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "CreatureHabitat_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Location" (
    "id" SERIAL NOT NULL,
    "name" VARCHAR(150) NOT NULL,
    "description" TEXT,
    "category" "LocationCategory" NOT NULL,
    "biomeId" INTEGER,
    "sourceId" INTEGER,
    "x" DOUBLE PRECISION,
    "y" DOUBLE PRECISION,
    "z" DOUBLE PRECISION,
    "depth" INTEGER,
    "accuracy" "LocationAccuracy" NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Location_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "DataSource" (
    "id" SERIAL NOT NULL,
    "name" VARCHAR(150) NOT NULL,
    "url" TEXT,
    "description" TEXT,
    "accessedAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "DataSource_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "Biome_name_key" ON "Biome"("name");

-- CreateIndex
CREATE UNIQUE INDEX "Resource_name_key" ON "Resource"("name");

-- CreateIndex
CREATE INDEX "ResourceSpawn_resourceId_idx" ON "ResourceSpawn"("resourceId");

-- CreateIndex
CREATE INDEX "ResourceSpawn_biomeId_idx" ON "ResourceSpawn"("biomeId");

-- CreateIndex
CREATE INDEX "ResourceSpawn_sourceId_idx" ON "ResourceSpawn"("sourceId");

-- CreateIndex
CREATE INDEX "ResourceSpawn_accuracy_idx" ON "ResourceSpawn"("accuracy");

-- CreateIndex
CREATE UNIQUE INDEX "Creature_name_key" ON "Creature"("name");

-- CreateIndex
CREATE INDEX "CreatureHabitat_creatureId_idx" ON "CreatureHabitat"("creatureId");

-- CreateIndex
CREATE INDEX "CreatureHabitat_biomeId_idx" ON "CreatureHabitat"("biomeId");

-- CreateIndex
CREATE INDEX "CreatureHabitat_sourceId_idx" ON "CreatureHabitat"("sourceId");

-- CreateIndex
CREATE INDEX "CreatureHabitat_accuracy_idx" ON "CreatureHabitat"("accuracy");

-- CreateIndex
CREATE INDEX "Location_name_idx" ON "Location"("name");

-- CreateIndex
CREATE INDEX "Location_category_idx" ON "Location"("category");

-- CreateIndex
CREATE INDEX "Location_biomeId_idx" ON "Location"("biomeId");

-- CreateIndex
CREATE INDEX "Location_sourceId_idx" ON "Location"("sourceId");

-- CreateIndex
CREATE INDEX "Location_accuracy_idx" ON "Location"("accuracy");

-- AddForeignKey
ALTER TABLE "ResourceSpawn" ADD CONSTRAINT "ResourceSpawn_resourceId_fkey" FOREIGN KEY ("resourceId") REFERENCES "Resource"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ResourceSpawn" ADD CONSTRAINT "ResourceSpawn_biomeId_fkey" FOREIGN KEY ("biomeId") REFERENCES "Biome"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ResourceSpawn" ADD CONSTRAINT "ResourceSpawn_sourceId_fkey" FOREIGN KEY ("sourceId") REFERENCES "DataSource"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "CreatureHabitat" ADD CONSTRAINT "CreatureHabitat_creatureId_fkey" FOREIGN KEY ("creatureId") REFERENCES "Creature"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "CreatureHabitat" ADD CONSTRAINT "CreatureHabitat_biomeId_fkey" FOREIGN KEY ("biomeId") REFERENCES "Biome"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "CreatureHabitat" ADD CONSTRAINT "CreatureHabitat_sourceId_fkey" FOREIGN KEY ("sourceId") REFERENCES "DataSource"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Location" ADD CONSTRAINT "Location_biomeId_fkey" FOREIGN KEY ("biomeId") REFERENCES "Biome"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Location" ADD CONSTRAINT "Location_sourceId_fkey" FOREIGN KEY ("sourceId") REFERENCES "DataSource"("id") ON DELETE SET NULL ON UPDATE CASCADE;
