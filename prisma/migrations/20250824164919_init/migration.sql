-- CreateEnum
CREATE TYPE "public"."CardType" AS ENUM ('BASIC', 'MULTIPLE_CHOICE', 'TRUE_FALSE', 'IMAGE_OCCLUSION', 'IMAGE_DISCOVERY', 'IMAGE_QUESTION');

-- CreateTable
CREATE TABLE "public"."User" (
    "id" TEXT NOT NULL,
    "clerkId" TEXT NOT NULL,

    CONSTRAINT "User_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Deck" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "userId" TEXT NOT NULL,

    CONSTRAINT "Deck_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Card" (
    "id" TEXT NOT NULL,
    "deckId" TEXT NOT NULL,
    "cardType" "public"."CardType" NOT NULL,

    CONSTRAINT "Card_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."BasicCard" (
    "id" TEXT NOT NULL,
    "front" TEXT NOT NULL,
    "back" TEXT NOT NULL,

    CONSTRAINT "BasicCard_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."MultipleChoiceCard" (
    "id" TEXT NOT NULL,
    "options" TEXT[],
    "correctOption" TEXT NOT NULL,

    CONSTRAINT "MultipleChoiceCard_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."TrueFalseCard" (
    "id" TEXT NOT NULL,
    "statement" TEXT NOT NULL,
    "isTrue" BOOLEAN NOT NULL,

    CONSTRAINT "TrueFalseCard_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."ImageOcclusionCard" (
    "id" TEXT NOT NULL,
    "imageUrl" TEXT NOT NULL,

    CONSTRAINT "ImageOcclusionCard_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Occlusion" (
    "id" TEXT NOT NULL,
    "imageOcclusionCardId" TEXT NOT NULL,
    "x" INTEGER NOT NULL,
    "y" INTEGER NOT NULL,
    "width" INTEGER NOT NULL,
    "height" INTEGER NOT NULL,

    CONSTRAINT "Occlusion_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."imageQuestionCard" (
    "id" TEXT NOT NULL,
    "imageUrl" TEXT NOT NULL,
    "question" TEXT NOT NULL,

    CONSTRAINT "imageQuestionCard_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Pointer" (
    "id" TEXT NOT NULL,
    "x" INTEGER NOT NULL,
    "y" INTEGER NOT NULL,
    "r" INTEGER NOT NULL,
    "theta" DOUBLE PRECISION NOT NULL,

    CONSTRAINT "Pointer_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."ImageDiscoveryCard" (
    "id" TEXT NOT NULL,
    "imageUrl" TEXT NOT NULL,

    CONSTRAINT "ImageDiscoveryCard_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."ImageDiscoveryCardPart" (
    "id" TEXT NOT NULL,
    "imageDiscoveryCardId" TEXT NOT NULL,
    "label" TEXT NOT NULL,
    "description" TEXT NOT NULL,
    "pointerId" TEXT NOT NULL,

    CONSTRAINT "ImageDiscoveryCardPart_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "User_clerkId_key" ON "public"."User"("clerkId");

-- AddForeignKey
ALTER TABLE "public"."Deck" ADD CONSTRAINT "Deck_userId_fkey" FOREIGN KEY ("userId") REFERENCES "public"."User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Card" ADD CONSTRAINT "Card_deckId_fkey" FOREIGN KEY ("deckId") REFERENCES "public"."Deck"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."BasicCard" ADD CONSTRAINT "BasicCard_id_fkey" FOREIGN KEY ("id") REFERENCES "public"."Card"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."MultipleChoiceCard" ADD CONSTRAINT "MultipleChoiceCard_id_fkey" FOREIGN KEY ("id") REFERENCES "public"."Card"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."TrueFalseCard" ADD CONSTRAINT "TrueFalseCard_id_fkey" FOREIGN KEY ("id") REFERENCES "public"."Card"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."ImageOcclusionCard" ADD CONSTRAINT "ImageOcclusionCard_id_fkey" FOREIGN KEY ("id") REFERENCES "public"."Card"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Occlusion" ADD CONSTRAINT "Occlusion_imageOcclusionCardId_fkey" FOREIGN KEY ("imageOcclusionCardId") REFERENCES "public"."ImageOcclusionCard"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."imageQuestionCard" ADD CONSTRAINT "imageQuestionCard_id_fkey" FOREIGN KEY ("id") REFERENCES "public"."Card"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Pointer" ADD CONSTRAINT "Pointer_id_fkey" FOREIGN KEY ("id") REFERENCES "public"."imageQuestionCard"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."ImageDiscoveryCard" ADD CONSTRAINT "ImageDiscoveryCard_id_fkey" FOREIGN KEY ("id") REFERENCES "public"."Card"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."ImageDiscoveryCardPart" ADD CONSTRAINT "ImageDiscoveryCardPart_pointerId_fkey" FOREIGN KEY ("pointerId") REFERENCES "public"."Pointer"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."ImageDiscoveryCardPart" ADD CONSTRAINT "ImageDiscoveryCardPart_imageDiscoveryCardId_fkey" FOREIGN KEY ("imageDiscoveryCardId") REFERENCES "public"."ImageDiscoveryCard"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
