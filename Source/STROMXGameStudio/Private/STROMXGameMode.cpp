#include "STROMXGameMode.h"
#include "STROMXPlayerCharacter.h"

ASTROMXGameMode::ASTROMXGameMode()
{
    DefaultPawnClass = ASTROMXPlayerCharacter::StaticClass();
}