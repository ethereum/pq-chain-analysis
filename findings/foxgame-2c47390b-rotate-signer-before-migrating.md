---
id: foxgame-2c47390b-rotate-signer-before-migrating
format: 2
title: FoxGame's future signer must be rotated before that account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing runs yet; once initialized, a signer whose account takes real code is refused until the owner
  replaces its key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2c47390b827708cfbb1f7460e8168925bfa8987d'
  name: FoxGame
  code: verified
  code_url: https://etherscan.io/address/0x2c47390b827708cfbb1f7460e8168925bfa8987d#code
  copies: 2
  family: 6d3b6c98bad8ba596333567cdf321764
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a signer whose account stays free of real code; replace it with setSignVerifier before it moves (EIP-7702
  delegations keep working).
evidence_level: source
checks:
- id: signer-field
  source: '0x2c47390b827708cfbb1f7460e8168925bfa8987d'
  file: contracts/FoxGame.sol
  line: 105
  has: address private signVerifier;
  says: the contract keeps one signer address in storage
  for:
  - what
- id: ecdsa-recover
  source: '0x2c47390b827708cfbb1f7460e8168925bfa8987d'
  file: contracts/FoxGame.sol
  lines:
  - 160
  - 163
  has: return ECDSAUpgradeable.recover(message, sig) == signVerifier;
  says: isValidSignature recovers the signature with ECDSA and compares it with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover-op
  source: '0x2c47390b827708cfbb1f7460e8168925bfa8987d'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 170
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library calls the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: claim-requires
  source: '0x2c47390b827708cfbb1f7460e8168925bfa8987d'
  file: contracts/FoxGame.sol
  line: 264
  has: require(isValidSignature(msg.sender, membership, expiration, seed, sig), "invalid signature");
  says: the claim function requires a valid signer signature for the caller
  for:
  - evidence-1
  - what
- id: claim-mint
  source: '0x2c47390b827708cfbb1f7460e8168925bfa8987d'
  file: contracts/FoxGame.sol
  line: 280
  has: foxCarrot.mint(msg.sender, reward);
  says: the claim function mints the reward token to the caller
  for:
  - what
- id: claim-unstake
  source: '0x2c47390b827708cfbb1f7460e8168925bfa8987d'
  file: contracts/FoxGame.sol
  line: 317
  has: foxNFT.safeTransferFrom(address(this), msg.sender, tokenId, "");
  says: unstaking sends the staked NFT back to the caller
  for:
  - what
- id: set-signer
  source: '0x2c47390b827708cfbb1f7460e8168925bfa8987d'
  file: contracts/FoxGame.sol
  lines:
  - 565
  - 567
  has: function setSignVerifier(address verifier) external onlyOwner { signVerifier = verifier; }
  says: only the owner can replace the signer with setSignVerifier
  for:
  - action
  - evidence-1
  - justification
  - what
- id: set-signer-gated
  call: '0x2c47390b827708cfbb1f7460e8168925bfa8987d'
  fn: setSignVerifier(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: setSignVerifier reverts for a caller other than the owner
  for:
  - what
- id: init-public
  source: '0x2c47390b827708cfbb1f7460e8168925bfa8987d'
  file: contracts/FoxGame.sol
  line: 129
  has: function initialize() public initializer {
  says: initialize is public and guarded only by the initializer modifier
  for:
  - action
  - what
- id: init-open
  call: '0x2c47390b827708cfbb1f7460e8168925bfa8987d'
  data: '0x8129fc1c'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: initialize() succeeds from an arbitrary caller at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: init-flag
  storage: '0x2c47390b827708cfbb1f7460e8168925bfa8987d'
  slot: 0
  is: 0
  says: the initializer flag in slot 0 is clear, so the contract was never initialized
  for:
  - evidence-2
  - justification
  - what
- id: init-owner
  source: '0x2c47390b827708cfbb1f7460e8168925bfa8987d'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  line: 34
  has: _setOwner(_msgSender());
  says: the initializer passes its caller to the owner setter
  for:
  - action
  - what
- id: owner-write
  source: '0x2c47390b827708cfbb1f7460e8168925bfa8987d'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  line: 74
  has: _owner = newOwner;
  says: the owner setter stores the new owner in the owner slot
  for:
  - what
- id: owner-zero
  call: '0x2c47390b827708cfbb1f7460e8168925bfa8987d'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'owner() returns the zero address: no owner is set'
  for:
  - evidence-2
  - justification
  - what
- id: signer-zero
  storage: '0x2c47390b827708cfbb1f7460e8168925bfa8987d'
  slot: 205
  is: 0
  says: 'the signer slot at 0xcd is zero: no signer is set'
  for:
  - evidence-2
  - what
- id: signer-slot-load
  bytecode: '0x2c47390b827708cfbb1f7460e8168925bfa8987d'
  has: 60cd54
  says: isValidSignature loads the signer from storage slot 0xcd
  for:
  - evidence-1
  - what
- id: signer-slot-store
  bytecode: '0x2c47390b827708cfbb1f7460e8168925bfa8987d'
  has: 60cd80546001600160a01b031916
  says: setSignVerifier writes the new signer into storage slot 0xcd
  for:
  - evidence-1
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2c47390b827708cfbb1f7460e8168925bfa8987d'
  is: 0
  says: the contract holds no ETH
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-2c47390b, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FoxGame is a dormant PQ-17 notice: it was never initialized, anyone can initialize it and set
    a signer, and once set a signer whose account takes real code is refused until the owner replaces it with setSignVerifier.
    The study filed the row LOW; a migration notice is INFORMATIONAL, and the refuter agreed on every part: the
    dormant state holds at the block, the only check is ECDSA recovery, and it is a standalone deployment. No correction
    to the draft.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the claim recovers with ECDSA against the stored signer, and the contract was never initialized so anyone can set the owner and signer."
  claims: "aa4e503357315a61a439af794a3d71e66e19333be476ad98304a8a3d434beb60"
related: []
---

## What happens

FoxGame's claim function releases staked NFTs and mints $CARROT only with an ECDSA signature from its stored signer. It was never initialized: owner and signer are unset, and it holds no ETH. Anyone can initialize it, become owner and set a signer; a signer whose account takes real code is refused.

## Evidence

- The [verified source](https://etherscan.io/address/0x2c47390b827708cfbb1f7460e8168925bfa8987d#code) recovers the claim signature with ECDSA and compares it with the stored signer, which only the owner can replace.
- The [contract](https://etherscan.io/address/0x2c47390b827708cfbb1f7460e8168925bfa8987d#code) was never initialized: owner and signer are unset, initialize succeeds for any caller, and it holds no ETH.

## Reviewer notes

### Mechanism

FoxGame keeps one signer address in storage (`address private signVerifier`, FoxGame.sol line 105; slot 0xcd, read by isValidSignature at bytecode 0x1632 and written by setSignVerifier at 0x15ab). claimRewardsAndUnstake (FoxGame.sol lines 263-282) requires isValidSignature(msg.sender, membership, expiration, seed, sig) at line 264 before unstaking NFTs (safeTransferFrom lines 317, 367, 425) and minting the reward token (line 280). isValidSignature (lines 160-163) builds getSigningHash (lines 153-155), applies toEthSignedMessageHash and compares ECDSAUpgradeable.recover(message, sig) with signVerifier (line 162); the library calls the ecrecover precompile (ECDSAUpgradeable.sol line 170). setSignVerifier (lines 565-567) is onlyOwner; the owner lives in slot 51 (OwnableUpgradeable). initialize (lines 129-140) is public with only the initializer modifier: it calls __Ownable_init, making the caller the owner (OwnableUpgradeable lines 33-34 and 72-75), and _pause(); togglePaused (lines 554-560) is onlyOwner. At block 26,438,999 the initializer flag (slot 0), owner slot 51, signer slot 205 and the stake counters are zero; initialize() succeeds from an arbitrary caller, owner() returns 0x0 and the contract holds no ETH. Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so a signer whose account takes real code fails isValidSignature until the owner replaces it with setSignVerifier. An EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: Not an implementation behind a proxy: the header facts read no proxy, no upgradeable admin and no DELEGATECALL; initialize() succeeds for any caller at the block, so the path is dormant, not closed for good.
- Ruled out: Not an ERC-1271 path for a signer with code: isValidSignature only compares ECDSAUpgradeable.recover with signVerifier (FoxGame.sol lines 160-163); no ERC-1271 call exists.
- Ruled out: Not a fixed-gas recovery: ECDSAUpgradeable.recover calls ecrecover directly (ECDSAUpgradeable.sol line 170); the contract sets no gas stipend.
- Ruled out: Not a signature another party acted on earlier: the caller presents the signature in the same claim and it authorises that claim; the stored key is replaceable by the owner, so this is a rotation notice.
- Ruled out: Not a direct path without the signature: claimRewardsAndUnstake is the only function that unstakes or mints rewards, and line 264 requires the signature unconditionally; stakeTokens only deposits.
- Ruled out: Not in use today: the contract was never initialized, holds no ETH and records no stake; two addresses run this code and this card reads this address's own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
