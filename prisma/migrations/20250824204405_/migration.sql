/*
  Warnings:

  - Added the required column `question` to the `MultipleChoiceCard` table without a default value. This is not possible if the table is not empty.

*/
-- AlterTable
ALTER TABLE "public"."MultipleChoiceCard" ADD COLUMN     "question" TEXT NOT NULL;
