---
id: questseason2implementationv2-32955b10-rotate-signer-before-migrating
format: 2
title: QuestSeason2 signer must rotate its key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The signer's key stops counting if its account takes real code; the owner can replace it before that.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x32955b1023b45cea1ea7eae895df53dd78c25f35'
  name: QuestSeason2ImplementationV2
  code: verified
  code_url: https://etherscan.io/address/0x0cc25e291735179cba35be3e84330b10c1bfca7d#code
  proxy_of: '0x0cc25e291735179cba35be3e84330b10c1bfca7d'
  copies: 2
  family: 3e78cda2ecda1458712bf2fd96818317
  upgradeable: 'yes'
  admin: '0x15c93cf3fc314038f713e4a7cb417d04dc19cb59'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 108
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: layout
  source: '0x0cc25e291735179cba35be3e84330b10c1bfca7d'
  file: src/QuestSeason2ImplementationV2.sol
  lines:
  - 78
  - 88
  has: address signer;
  says: the layout's seventh field is `address signer`, after six mappings
  for:
  - notes
- id: base-slot
  source: '0x0cc25e291735179cba35be3e84330b10c1bfca7d'
  file: src/QuestSeason2ImplementationV2.sol
  line: 90
  has: bytes32 internal constant STORAGE_SLOT = keccak256("quirkies.quest.season2.storage");
  says: the layout starts at keccak256 of that string
  for:
  - notes
- id: signer-storage
  storage: '0x32955b1023b45cea1ea7eae895df53dd78c25f35'
  slot: '0x5c96d1192cc61632da45f840d9d82a249939e2c3b52db93f174dca963cec250b'
  is: '0xcca3b97da10fba4abda1b4309121ef73c8500870'
  says: the signer field (base slot + 6) holds 0xcca3b97d…0870 at the block
  for:
  - evidence-3
  - what
- id: closed-time-slot
  storage: '0x32955b1023b45cea1ea7eae895df53dd78c25f35'
  slot: '0x5c96d1192cc61632da45f840d9d82a249939e2c3b52db93f174dca963cec250c'
  is: 1700201663
  says: the next field holds the value claimClosedTime() returns, which fixes the base slot and the offsets
  for:
  - notes
- id: window-slot
  storage: '0x32955b1023b45cea1ea7eae895df53dd78c25f35'
  slot: '0x5c96d1192cc61632da45f840d9d82a249939e2c3b52db93f174dca963cec250d'
  is: 46656000
  says: the field after that holds the value claimableWindow() returns
  for:
  - notes
- id: signer-no-code
  code: '0xcca3b97da10fba4abda1b4309121ef73c8500870'
  is: empty
  says: the signer's account holds no code, so an ECDSA key controls it
  for:
  - evidence-3
- id: unstake-recover
  source: '0x0cc25e291735179cba35be3e84330b10c1bfca7d'
  file: src/QuestSeason2ImplementationV2.sol
  line: 304
  has: if (hash.toEthSignedMessageHash().recover(signatures[i]) != QuestSeason2Storage.layout().signer) {
  says: batchUnstake reverts unless the signature recovers to the stored signer
  for:
  - evidence-1
  - what
- id: claim-recover
  source: '0x0cc25e291735179cba35be3e84330b10c1bfca7d'
  file: src/QuestSeason2ImplementationV2.sol
  line: 460
  has: if (hash.toEthSignedMessageHash().recover(signatures[i]) != QuestSeason2Storage.layout().signer) {
  says: batchClaim reverts unless the signature recovers to the stored signer
  for:
  - what
- id: stakeinx-recover
  source: '0x0cc25e291735179cba35be3e84330b10c1bfca7d'
  file: src/QuestSeason2ImplementationV2.sol
  line: 557
  has: if (ethHash.recover(signature) != QuestSeason2Storage.layout().signer) revert ErrInvalidSignature();
  says: batchStakeInxs reverts unless the signature recovers to the stored signer
  for:
  - what
- id: unstakeinx-recover
  source: '0x0cc25e291735179cba35be3e84330b10c1bfca7d'
  file: src/QuestSeason2ImplementationV2.sol
  line: 593
  has: if (ethHash.recover(signature) != QuestSeason2Storage.layout().signer) revert ErrInvalidSignature();
  says: batchUnstakeInxs reverts unless the signature recovers to the stored signer
  for:
  - what
- id: ecdsa-zero
  source: '0x0cc25e291735179cba35be3e84330b10c1bfca7d'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 152
  - 155
  has: return (address(0), RecoverError.InvalidSignature);
  says: a recovery that returns no address becomes an error
  for:
  - justification
  - what
- id: ecdsa-revert
  source: '0x0cc25e291735179cba35be3e84330b10c1bfca7d'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: that error reverts the call, so the signed function fails
  for:
  - evidence-1
  - what
- id: set-signer
  source: '0x0cc25e291735179cba35be3e84330b10c1bfca7d'
  file: src/QuestSeason2ImplementationV2.sol
  lines:
  - 610
  - 612
  has: function setSigner(address signer_) external onlyOwner {
  says: setSigner writes the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: only-owner
  source: '0x0cc25e291735179cba35be3e84330b10c1bfca7d'
  file: src/OwnableUpgradeable.sol
  lines:
  - 53
  - 55
  has: 'require(owner() == msg.sender, "Ownable: caller is not the owner");'
  says: onlyOwner requires the caller to be the owner
  for:
  - evidence-2
- id: owner
  call: '0x32955b1023b45cea1ea7eae895df53dd78c25f35'
  fn: owner()(address)
  is: '0x0a0a2b62f8d2bc0f3cc04591a062978516d18c51'
  says: the owner at the block is 0x0a0a2b62…8c51
  for:
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0x0a0a2b62f8d2bc0f3cc04591a062978516d18c51'
  min: 1
  says: the owner is an account that has sent transactions, so it can call setSigner
  for:
  - action
  - evidence-2
  - what
- id: claim-closed-time
  call: '0x32955b1023b45cea1ea7eae895df53dd78c25f35'
  fn: claimClosedTime()(uint256)
  is: 1700201663
  says: the claim closed time at the block
  for:
  - notes
- id: claim-window
  call: '0x32955b1023b45cea1ea7eae895df53dd78c25f35'
  fn: claimableWindow()(uint256)
  is: 46656000
  says: 'the claim window at the block: 540 days, so claims ended in May 2025'
  for:
  - notes
- id: claim-shut
  call: '0x32955b1023b45cea1ea7eae895df53dd78c25f35'
  fn: batchClaim(((uint256,uint256,uint256,uint256),bool,bool,bool,bool)[],bytes[])()
  args:
  - []
  - []
  reverts_with: '0xfd38adf0'
  says: 'the claim entry point reverts at the block with ErrClaimWindowClosed: the window has ended'
  for:
  - what
- id: reopen
  source: '0x0cc25e291735179cba35be3e84330b10c1bfca7d'
  file: src/QuestSeason2ImplementationV2.sol
  lines:
  - 641
  - 649
  has: QuestSeason2Storage.layout().claimClosedTime = 0;
  says: setClaimClosed(false) clears the closed time, so the owner can reopen claims
  for:
  - what
- id: unstake-open
  source: '0x0cc25e291735179cba35be3e84330b10c1bfca7d'
  file: src/QuestSeason2ImplementationV2.sol
  lines:
  - 284
  - 325
  has: QuestSeason2Storage.layout().nonceMap[msg.sender] = __n + 1;
  says: 'batchUnstake has no time or flag guard: its gates are the signature and token ownership, and it ends by
    writing the caller''s nonce'
  for:
  - what
- id: unstake-ownership
  source: '0x0cc25e291735179cba35be3e84330b10c1bfca7d'
  file: src/QuestSeason2ImplementationV2.sol
  line: 216
  has: if (IERC721(QUIRKIES_ADDRESS).ownerOf(quirkieTokenID_) != tokenOwner_) {
  says: the unstake path only clears the stake of tokens the caller owns
  for:
  - notes
- id: owner-unstake
  source: '0x0cc25e291735179cba35be3e84330b10c1bfca7d'
  file: src/QuestSeason2ImplementationV2.sol
  lines:
  - 617
  - 639
  has: function batchUnstakeOwner(address tokenOwner_, InxTeam[] memory teams) external onlyOwner {
  says: the owner can unstake for a token owner without a signature
  for:
  - notes
- id: unstake-real
  tx: '0xe4da6bea569c5567f55a85647101502239cb36910af5d7bf9168de1d1b090dd0'
  to: '0x32955b1023b45cea1ea7eae895df53dd78c25f35'
  ok: true
  says: a real batchUnstake call to this address succeeded in block 26,418,316
  for:
  - notes
- id: unstake-event
  logs: '0x32955b1023b45cea1ea7eae895df53dd78c25f35'
  topic: '0xef1de9a3bbf6414e221a9f3465341f10df10d5561e817fe9289ef11fe5a06391'
  from: 26418316
  to: 26418316
  count: 1
  has: '0x9b1ddba2f34b11f3a2336f0acd2c9d4c9059e0c3'
  says: that call emitted the unstake event for its sender, so it passed the signature check
  for:
  - notes
- id: unstake-selector
  selector: '0x0cc25e291735179cba35be3e84330b10c1bfca7d'
  fn: batchUnstake(((uint256,uint256,uint256),uint256,uint256)[],bytes[])
  says: the running implementation holds batchUnstake's selector 0x9750ddca
  for:
  - notes
- id: claim-selector
  selector: '0x0cc25e291735179cba35be3e84330b10c1bfca7d'
  fn: batchClaim(((uint256,uint256,uint256,uint256),bool,bool,bool,bool)[],bytes[])
  says: the running implementation holds batchClaim's selector
  for:
  - notes
- id: setter-selector
  selector: '0x0cc25e291735179cba35be3e84330b10c1bfca7d'
  fn: setSigner(address)
  says: the running implementation holds setSigner's selector
  for:
  - notes
- id: no-1271
  bytecode: '0x0cc25e291735179cba35be3e84330b10c1bfca7d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x0cc25e291735179cba35be3e84330b10c1bfca7d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-32955b10, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: QuestSeason2''s proxy checks one stored signer (0xcca3b97d…0870, no code) with OpenZeppelin 4.8
    ECDSA in four functions (batchUnstake, batchClaim, batchStakeInxs, batchUnstakeInxs) and setSigner (onlyOwner,
    owner a live EOA with nonce 385) replaces it, so the key holder rotates before its account takes real code.
    Re-rated LOW to INFORMATIONAL (migration notice, PQ-17). The claim path is shut by an ended window the owner
    can reopen; the unstake and INX paths are open. The sender-gas-limits issue on this address is a separate card,
    named only in ruled_out. Refuter agreed; no corrections. Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Proxy 0x3295 delegates to 0x0cc25; four functions recover with OZ 4.8 ECDSA against the stored signer (slot 0x5c96..250b = 0xcca3, no code); setSigner onlyOwner, owner live; claim window shut, other paths open"
  claims: "8abdf3bf3803c6283d6bfc9187515ec1fb9483e79099523787d8a950cf3a4d96"
- who: "parithosh:01a25b38-d1bd, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran ok: the four signed functions require recovery to the stored signer, a real batchUnstake succeeded 20 days earlier, and the ended claim window with owner reopen states the paths' states."
  claims: "8abdf3bf3803c6283d6bfc9187515ec1fb9483e79099523787d8a950cf3a4d96"
related: []
---

## What happens

QuestSeason2 checks one stored signer's signature for unstaking, INX staking and claims. Claims are shut by an ended window the owner can reopen; the other calls stay open. If the signer's account takes real code, those calls revert until it is replaced; an EIP-7702 delegation still works.

## Evidence

- [batchUnstake](https://etherscan.io/address/0x0cc25e291735179cba35be3e84330b10c1bfca7d#code) reverts unless the signature recovers to the stored signer.
- [setSigner](https://etherscan.io/address/0x0cc25e291735179cba35be3e84330b10c1bfca7d#code) replaces the signer, and its owner is a live account that can call it.
- The stored signer is [0xcca3…0870](https://etherscan.io/address/0xcca3b97da10fba4abda1b4309121ef73c8500870), an account with no code.

## Reviewer notes

### Mechanism

Users call the proxy at 0x3295…5f35, which delegates to 0x0cc25e29…ca7d (EIP-1967 slot). QuestSeason2Storage.layout() starts at keccak256('quirkies.quest.season2.storage'); the seventh field of its Layout is `address signer`, so slot 0x5c96…250b holds it: 0xcca3b97d…0870 at the block. Four external functions recover with OpenZeppelin 4.8 ECDSA and compare with that field: batchUnstake (line 304), batchClaim (460), batchStakeInxs (557) and batchUnstakeInxs (593); none calls ERC-1271 or asks the signer. Guards: batchClaim is shut at the block because claimClosedTime 1,700,201,663 plus claimableWindow 46,656,000 is below the block time, and setClaimClosed(false) clears the closed time, so the owner can reopen it. batchUnstake and the INX stake and unstake functions have no window or flag: their gates are the signature and token ownership, and batchUnstake ends by writing the caller's nonce (line 323). setSigner (line 610) is onlyOwner; owner() is 0x0a0a2b62…8c51, an EOA with nonce 385. Under EIP-8151 ecrecover returns nothing for an account with real code, ECDSA.recover then reverts 'ECDSA: invalid signature', so all four functions revert until the owner replaces the signer; a 7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path for a signer with real code: neither isValidSignature selector is in the runtime code, and no branch in the source asks the signer.
- Ruled out: An unused implementation: this is the proxy users call, with its own owner, signer and nonces; a real unstake call succeeded in block 26,418,316, and it had 108 calls in the 90 days to the block.
- Ruled out: A path closed for good: claims are shut by the window, but setClaimClosed(false) reopens them and the owner is live; unstaking and INX staking have no window.
- Ruled out: A direct path that would make the signer unnecessary for users: batchUnstakeOwner is onlyOwner and unstakes for a token owner without a signature, so the team can still clear a stake by hand, but a user cannot.
- Ruled out: A user's own account taking real code: the recovered address is the stored signer, never the caller, so users' migration does not change these calls.
- Ruled out: A replay in the dossier: the real unstake call also fails under EIP-8151 alone, which is the separate sender-gas-limits row for this address; it is not cited here. Runs of the dossier's fork with real code at the signer also fail, but the published replay record does not hold them, so the card rests on source and state reads.
- Ruled out: Off chain, the seven signatures of that call each recover to 0xcca3b97d…0870: the signing key is the stored one.
- Ruled out: Other copies: 2 addresses run this code; this card reads this address's own state, signer and owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
