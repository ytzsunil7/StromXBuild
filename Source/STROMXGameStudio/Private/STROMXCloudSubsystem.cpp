#include "STROMXCloudSubsystem.h"
#include "HttpModule.h"
#include "Interfaces/IHttpRequest.h"
#include "Interfaces/IHttpResponse.h"

void USTROMXCloudSubsystem::Initialize(FSubsystemCollectionBase& Collection)
{
    Super::Initialize(Collection);
    GConfig->GetString(
        TEXT("/Script/STROMXGameStudio.STROMXCloudSettings"),
        TEXT("ApiBaseUrl"),
        ApiBaseUrl,
        GGameIni
    );
    if (ApiBaseUrl.IsEmpty())
    {
        ApiBaseUrl = TEXT("https://api.example.com");
    }
}

void USTROMXCloudSubsystem::CheckCloudHealth()
{
    const FString Url = ApiBaseUrl / TEXT("health");
    TSharedRef<IHttpRequest, ESPMode::ThreadSafe> Request = FHttpModule::Get().CreateRequest();
    Request->SetURL(Url);
    Request->SetVerb(TEXT("GET"));
    Request->SetHeader(TEXT("Accept"), TEXT("application/json"));

    Request->OnProcessRequestComplete().BindLambda(
        [this](FHttpRequestPtr Req, FHttpResponsePtr Response, bool bConnected)
        {
            const bool bOk = bConnected && Response.IsValid() &&
                EHttpResponseCodes::IsOk(Response->GetResponseCode());
            const FString Message = Response.IsValid()
                ? Response->GetContentAsString()
                : TEXT("Cloud service unavailable");
            OnHealthCheckComplete.Broadcast(bOk, Message);
        }
    );
    Request->ProcessRequest();
}