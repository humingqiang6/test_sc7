#include "PlayerInputHandler1761573692.h"
#include "Engine/World.h"
#include "GameFramework/Pawn.h"
#include "GameFramework/Controller.h"
#include "GameFramework/Character.h"
#include "Components/InputComponent.h"

// Sets default values
APlayerInputHandler1761573692::APlayerInputHandler1761573692()
{
 	// Set this character to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
	PrimaryActorTick.bCanEverTick = true;
}

// Called when the game starts or when spawned
void APlayerInputHandler1761573692::BeginPlay()
{
	Super::BeginPlay();
}

// Called every frame
void APlayerInputHandler1761573692::Tick(float DeltaTime)
{
	Super::Tick(DeltaTime);
}

// Called to bind functionality to input
void APlayerInputHandler1761573692::SetupPlayerInputComponent(UInputComponent* PlayerInputComponent)
{
	Super::SetupPlayerInputComponent(PlayerInputComponent);

	// Bind movement events
	PlayerInputComponent->BindAxis("MoveForward", this, &APlayerInputHandler1761573692::MoveForward);
	PlayerInputComponent->BindAxis("MoveRight", this, &APlayerInputHandler1761573692::MoveRight);
	PlayerInputComponent->BindAxis("LookUp", this, &APlayerInputHandler1761573692::LookUp);
	PlayerInputComponent->BindAxis("Turn", this, &APlayerInputHandler1761573692::Turn);

	// Bind action events
	PlayerInputComponent->BindAction("Jump", IE_Pressed, this, &APlayerInputHandler1761573692::Jump);
	PlayerInputComponent->BindAction("Shoot", IE_Pressed, this, &APlayerInputHandler1761573692::Shoot);
}

void APlayerInputHandler1761573692::MoveForward(float Value)
{
	if (Value != 0.0f)
	{
		// Get the forward direction and add movement in that direction
		const FRotator Rotation = GetControlRotation();
		const FVector Direction = FRotationMatrix(Rotation).GetUnitAxis(EAxis::X);
		ACharacter* const Character = Cast<ACharacter>(GetPawn());
		if (Character != nullptr)
		{
			Character->AddMovementInput(Direction, Value);
		}
	}
}

void APlayerInputHandler1761573692::MoveRight(float Value)
{
	if (Value != 0.0f)
	{
		// Get the right direction and add movement in that direction
		const FRotator Rotation = GetControlRotation();
		const FVector Direction = FRotationMatrix(Rotation).GetUnitAxis(EAxis::Y);
		ACharacter* const Character = Cast<ACharacter>(GetPawn());
		if (Character != nullptr)
		{
			Character->AddMovementInput(Direction, Value);
		}
	}
}

void APlayerInputHandler1761573692::LookUp(float Value)
{
	if (Value != 0.0f)
	{
		AddControllerPitchInput(Value);
	}
}

void APlayerInputHandler1761573692::Turn(float Value)
{
	if (Value != 0.0f)
	{
		AddControllerYawInput(Value);
	}
}

void APlayerInputHandler1761573692::Jump()
{
	ACharacter* const Character = Cast<ACharacter>(GetPawn());
	if (Character != nullptr)
	{
		Character->Jump();
	}
}

void APlayerInputHandler1761573692::Shoot()
{
	// Implement shooting functionality here
	UE_LOG(LogTemp, Warning, TEXT("Player is shooting!"));
}