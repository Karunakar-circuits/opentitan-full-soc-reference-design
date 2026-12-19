# 5. Secure boot, lifecycle, provisioning and attestation

## Secure boot chain
1. Reset enters an immutable/anchored ROM stage.
2. ROM validates the next boot stage using configured trust material.
3. Each verified stage authenticates the next stage before transfer of control.
4. Access to secrets and security services is conditioned on lifecycle and boot state.

## Lifecycle and provisioning
Device lifecycle represents manufacturing, provisioning, operation and return/
repair states. OTP-backed transitions are generally irreversible; ownership-related
state and flash-backed state have their own transition rules. Always consult the
current lifecycle specification before describing exact state transitions.

## Attestation and ownership
Attestation provides evidence about device identity and boot/configuration state.
Ownership transfer supports changing the entity that controls the device and its
credentials. Study the creator identity, owner identity, key derivation, key versioning,
firmware update and ownership-transfer specifications together.

## Exercises
- Draw the secure boot trust chain and list what each stage verifies.
- Explain which assets are provisioned in manufacturing versus owner provisioning.
- Map lifecycle state to debug and key-manager permissions.
- Describe how firmware update preserves a trusted boot chain.
- Distinguish authentication, integrity, confidentiality and attestation.
