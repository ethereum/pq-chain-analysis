---
id: tokenclaim-51f2597c-rotate-signer-before-migrating
format: 2
title: Token claims stop if the trusted signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the manager's owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x51f2597c8e7d19bb3e1847c3f5aab804e57481ca'
  name: TokenClaim
  code: verified
  code_url: https://etherscan.io/address/0x51f2597c8e7d19bb3e1847c3f5aab804e57481ca#code
  copies: 13
  family: 68fa2f557af23f1358fd4fa6d92149b9
  upgradeable: 'no'
  admin: '0xbb8297cad6ea2866aeee761ab84a175896a1e005'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the trusted signer with setTrustedSigner before the signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x51f2597c8e7d19bb3e1847c3f5aab804e57481ca'
  file: contracts/TokenClaim.sol
  line: 130
  has: address recoveredSigner = ECDSA.recover(ethSignedMessageHash, signature);
  says: claimTokens recovers the claim signature with OpenZeppelin ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x51f2597c8e7d19bb3e1847c3f5aab804e57481ca'
  file: contracts/TokenClaim.sol
  line: 132
  has: if (recoveredSigner != presaleManager.trustedSigner()) revert InvalidSignature();
  says: the recovered address must equal the manager's trustedSigner
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x51f2597c8e7d19bb3e1847c3f5aab804e57481ca'
  file: contracts/TokenClaim.sol
  lines:
  - 137
  - 142
  has: token.safeTransfer(msg.sender, totalAmount);
  says: a valid claim pays the presale token held here to the claimer
  for:
  - what
- id: nullrevert
  source: '0x51f2597c8e7d19bb3e1847c3f5aab804e57481ca'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 150
  has: if (signer == address(0)) {
  says: an empty recovery is an invalid signature and recover reverts; no ERC-1271 fallback
  for:
  - what
- id: setter
  source: '0x51f2597c8e7d19bb3e1847c3f5aab804e57481ca'
  file: contracts/PresaleManager.sol
  lines:
  - 177
  - 181
  has: function setTrustedSigner(address _newSigner) external onlyOwner onlyWhenPresaleCreated {
  says: the manager's owner replaces the trusted signer
  for:
  - action
  - evidence-2
  - justification
- id: slot2
  storage: '0x51f2597c8e7d19bb3e1847c3f5aab804e57481ca'
  slot: '0x2'
  is: '0x00000000000000000000000086f6f46b73c9d72c71199e29ca52111d4cd04762'
  says: presaleManager is 0x86f6f46b73c9d72c71199e29ca52111d4cd04762; claimsActive (byte 20) and emergencyPaused
    (byte 21) are both false
  for:
  - what
- id: tcowner
  call: '0x51f2597c8e7d19bb3e1847c3f5aab804e57481ca'
  fn: owner()(address)
  is: '0xbb8297cad6ea2866aeee761ab84a175896a1e005'
  says: this contract's owner, who can switch claims on, unpause, repoint the manager and sweep
  for:
  - evidence-2
  - what
- id: tge
  call: '0x86f6f46b73c9d72c71199e29ca52111d4cd04762'
  fn: getPresaleStatus()(uint8,bool,bool,bool,bool)
  is:
  - 1
  - false
  - true
  - true
  - true
  says: the manager's TGE has passed (last value), so the owner can switch claims on
  for:
  - what
- id: signer
  call: '0x86f6f46b73c9d72c71199e29ca52111d4cd04762'
  fn: trustedSigner()(address)
  is: '0xbb8297cad6ea2866aeee761ab84a175896a1e005'
  says: the trusted signer at the block is the same account as both owners
  for:
  - evidence-2
  - what
- id: pmowner
  call: '0x86f6f46b73c9d72c71199e29ca52111d4cd04762'
  fn: owner()(address)
  is: '0xbb8297cad6ea2866aeee761ab84a175896a1e005'
  says: the manager's owner, who can call setTrustedSigner
  for:
  - action
  - evidence-2
  - justification
- id: signercode
  code: '0xbb8297cad6ea2866aeee761ab84a175896a1e005'
  is: empty
  says: the signer has no code at the block, so its signatures recover today
  for:
  - what
- id: pmsetter
  selector: '0x86f6f46b73c9d72c71199e29ca52111d4cd04762'
  fn: setTrustedSigner(address)
  says: the deployed manager has setTrustedSigner (0x56a1c701)
  for:
  - action
  - evidence-2
  - justification
- id: toggle
  source: '0x51f2597c8e7d19bb3e1847c3f5aab804e57481ca'
  file: contracts/TokenClaim.sol
  lines:
  - 67
  - 69
  has: claimsActive = !claimsActive;
  says: the owner switches claims on or off once the TGE has passed
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-51f2597c-2, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-119, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from signed-shortcut-lost (LOW) to rotate-signer-before-migrating, INFORMATIONAL PQ-17 (confirmed):
    TokenClaim pays claims only on a signature from the presale manager''s stored trustedSigner, which the owner
    replaces with setTrustedSigner. Dormant: claims are off and the owner can switch them on. Two refuters agreed;
    the card check accepted.'
- who: "reader-119"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: TokenClaim.sol 130-132 ECDSA.recover vs manager trustedSigner; slot2, tge, signer/owner reads and setTrustedSigner (state Active, so callable) back every claim"
  claims: "c51a7939ec4e784c88473b5ca27f40c8526bc5b72a5662327e0ab7168db1b4c9"
related: []
---

## What happens

It pays presale tokens to a claimer only with an ECDSA signature from the trusted signer stored in its presale manager. Claims are off at the block; the owner can reopen them. If the signer's account takes real code, claims revert until the key is replaced; an EIP-7702 delegation still works.

## Evidence

- [claimTokens](https://etherscan.io/address/0x51f2597c8e7d19bb3e1847c3f5aab804e57481ca#code) recovers the signature with ECDSA and reverts unless it matches the manager's trustedSigner.
- The [manager](https://etherscan.io/address/0x86f6f46b73c9d72c71199e29ca52111d4cd04762#code)'s owner can set a new signer with setTrustedSigner; one account is that owner, the signer and this owner.

## Reviewer notes

### Mechanism

claimTokens (TokenClaim.sol 108-145) checks emergencyPaused, claimsActive and that the manager's TGE has passed, then hashes the caller, amounts, deadline, chain id and this address, recovers the signature with OpenZeppelin ECDSA (line 130) and reverts unless it equals presaleManager.trustedSigner() (line 132). It then pays the token from its own balance to the caller. The claimer signs nothing: the key is an operator's. At the block claimsActive is false and emergencyPaused false (slot 2); the TGE has passed, so the owner can switch claims on with toggleClaims (67-71). The manager's owner replaces the key with setTrustedSigner (PresaleManager.sol 177-183); this contract's owner can also point it at another manager (updatePresaleManager, 77-81). The signer, both owners are one account without code; owner functions check msg.sender, so they still work from that account after it takes real code.

### Checks

- Header facts: this address alone, at block 26,438,999; 13 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: ECDSA.recover calls ecrecover and reverts on a zero result (ECDSA.sol 91-95, 148-150); no isValidSignature in the source.
- Ruled out: a direct twin (PQ-19): no function pays a claimer's allocation without the signer's signature; recoverERC20 (183-192) is an owner sweep, allowed for the presale token only while claims are off.
- Ruled out: an unused implementation: the contract is built by its constructor (55-59) and has no initializer.
- Ruled out: the token balance left for claims was not read; the card says nothing about holdings.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
