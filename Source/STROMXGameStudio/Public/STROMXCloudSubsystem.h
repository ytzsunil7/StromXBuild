#pragma once

#include "CoreMinimal.h"
#include "Subsystems/GameInstanceSubsystem.h"
#include "STROMXCloudSubsystem.generated.h"

DECLARE_DYNAMIC_MULTICAST_DELEGATE_TwoParams(FSTROMXCloudResult, bool, bSuccess, const FString&, Message);

UCLASS()
class STROMXGAMESTUDIO_API USTROMXCloudSubsystem : public UGameInstanceSubsystem
{
    GENERATED_BODY()

public:
    virtual void Initialize(FSubsystemCollectionBase& Collection) override;
    UPROPERTY(BlueprintAssignable, Category="STROMX|Cloud")
    FSTROMXCloudResult OnHealthCheckComplete;

    UFUNCTION(BlueprintCallable, Category="STROMX|Cloud")
    void CheckCloudHealth();

    UFUNCTION(BlueprintPure, Category="STROMX|Cloud")
    FString GetApiBaseUrl() const { return ApiBaseUrl; }

private:
    FString ApiBaseUrl;
};