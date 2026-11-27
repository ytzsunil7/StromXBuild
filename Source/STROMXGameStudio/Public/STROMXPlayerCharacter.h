#pragma once

#include "CoreMinimal.h"
#include "GameFramework/Character.h"
#include "STROMXPlayerCharacter.generated.h"

class USpringArmComponent;
class UCameraComponent;

UCLASS()
class STROMXGAMESTUDIO_API ASTROMXPlayerCharacter : public ACharacter
{
    GENERATED_BODY()

public:
    ASTROMXPlayerCharacter();

protected:
    UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category="STROMX|Camera")
    TObjectPtr<USpringArmComponent> CameraBoom;

    UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category="STROMX|Camera")
    TObjectPtr<UCameraComponent> FollowCamera;
};