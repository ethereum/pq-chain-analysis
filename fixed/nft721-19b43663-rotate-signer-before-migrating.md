---
id: nft721-19b43663-rotate-signer-before-migrating
format: 2
title: Spirit Gates allowlist mints stop if their signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can replace the signer first with
  setWhitelist.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x19b436638d31bf38ba33924e6e25f8ce2a764a52'
  name: NFT721
  code: verified
  code_url: https://etherscan.io/address/0x19b436638d31bf38ba33924e6e25f8ce2a764a52#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4a5ab7a444f92254123bdaedbefec6a2218b22c0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 84
impact: liveness
action: Replace the allowlist signer with setWhitelist before that signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x19b436638d31bf38ba33924e6e25f8ce2a764a52'
  file: contracts/EthereumContracts/contracts/utils/IWhitelistable_ECDSA.sol
  lines:
  - 111
  - 112
  has: address _signer_ = ecrecover( _digest_, proof_.v, proof_.r, proof_.s );
  says: the proof is recovered with ecrecover and compared with the stored signer, with no other branch
  for:
  - evidence-1
  - justification
  - what
- id: gates
  source: '0x19b436638d31bf38ba33924e6e25f8ce2a764a52'
  file: contracts/Asteria/NFT721.sol
  line: 464
  has: isWhitelisted( msg.sender, PRIVATE_SALE, alloted_, proof_, qty_ )
  says: the allowlist mint checks the buyer's signed allotment
  for:
  - what
- id: signer
  storage: '0x19b436638d31bf38ba33924e6e25f8ce2a764a52'
  slot: '0x4'
  is: '0x000000000000000000000000b75c0388098909ffc178c354ea03061565c11dfd'
  says: the stored signer (_adminSigner, slot 4) is 0xb75c...1dfd
  for:
  - evidence-1
  - what
- id: signercode
  code: '0xb75c0388098909ffc178c354ea03061565c11dfd'
  is: empty
  says: the signer is an account without code
  for:
  - notes
- id: signernonce
  nonce: '0xb75c0388098909ffc178c354ea03061565c11dfd'
  is: 0
  says: the signer key has never sent a transaction
  for:
  - notes
- id: proof
  call: '0x19b436638d31bf38ba33924e6e25f8ce2a764a52'
  data: '0x1a3f839d000000000000000000000000822a2aef1c4da3d313096a099bfe21afdd9997a6000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000021eec01966887bf955c4066577af159a600d78a4af3f73cf90b42940e05687782050ee222bd978c303994a9326bc8f1eb776d7ad9a3b1b1e623e087620e7c0dca000000000000000000000000000000000000000000000000000000000000001b'
  override:
    '0x19b436638d31bf38ba33924e6e25f8ce2a764a52':
      stateDiff:
        '0xecc0866e8f5efe8459604986dfeea4851e32c7f7e38bbf0d225694eebbc3dc46': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: 'with the buyer''s used allotment reset, checkWhitelistAllowance accepts the 2022 proof: it still recovers
    to the stored signer'
  for:
  - evidence-3
  - what
- id: tx
  tx: '0xe911a6658c26efdadf7d779b2dab4dd8759075299f66f69c4ba59e508bd9e2e5'
  to: '0x19b436638d31bf38ba33924e6e25f8ce2a764a52'
  ok: true
  says: an allowlist mint (mintPrivate) with that proof succeeded in 2022
  for:
  - evidence-3
- id: pause
  call: '0x19b436638d31bf38ba33924e6e25f8ce2a764a52'
  fn: getPauseState()(uint8)
  is: 0
  says: the sale state is 0, paused
  for:
  - evidence-2
  - what
- id: statecheck
  source: '0x19b436638d31bf38ba33924e6e25f8ce2a764a52'
  file: contracts/Asteria/NFT721.sol
  lines:
  - 222
  - 226
  has: if ( _currentState_ != PRIVATE_SALE && _currentState_ != WAITLIST_SALE ) {
  says: the allowlist mints run only in the private or waitlist sale state
  for:
  - what
- id: setpause
  source: '0x19b436638d31bf38ba33924e6e25f8ce2a764a52'
  file: contracts/Asteria/NFT721.sol
  lines:
  - 784
  - 788
  has: function setPauseState( uint8 newState_ ) external onlyOwner {
  says: the owner sets the sale state
  for:
  - evidence-2
  - what
- id: setwl
  source: '0x19b436638d31bf38ba33924e6e25f8ce2a764a52'
  file: contracts/Asteria/NFT721.sol
  lines:
  - 845
  - 846
  has: function setWhitelist( address adminSigner_ ) external onlyOwner {
  says: the owner replaces the allowlist signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x19b436638d31bf38ba33924e6e25f8ce2a764a52'
  fn: owner()(address)
  is: '0x4a5ab7a444f92254123bdaedbefec6a2218b22c0'
  says: the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x4a5ab7a444f92254123bdaedbefec6a2218b22c0'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: ownernonce
  nonce: '0x4a5ab7a444f92254123bdaedbefec6a2218b22c0'
  is: 198
  says: the owner has sent 198 transactions, a live key
  for:
  - justification
  - what
- id: minted
  call: '0x19b436638d31bf38ba33924e6e25f8ce2a764a52'
  fn: supplyMinted()(uint256)
  is: 3623
  says: 3,623 tokens are minted
  for:
  - evidence-2
- id: maxsupply
  storage: '0x19b436638d31bf38ba33924e6e25f8ce2a764a52'
  slot: '0xa'
  is: '0x0000000000000000000000000000000000000000000000000000000000001770'
  says: maxSupply (slot 10) is 6,000
  for:
  - evidence-2
- id: reserve
  storage: '0x19b436638d31bf38ba33924e6e25f8ce2a764a52'
  slot: '0x7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the reserve (slot 7) is 0, so 6,000 - 0 - 3,623 = 2,377 are left for sale
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-19b43663, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Spirit Gates NFT: allowlist mints, waitlist mints and claims accept a proof only when ecrecover returns
    the signer in slot 4, with no ERC-1271 path; the owner, a live account, can replace it with setWhitelist. Confirmed
    INFORMATIONAL PQ-17, dormant: sales are paused and the owner can reopen them, with 2,377 of 6,000 left. Corrected
    the earlier note, which said the signer was the owner. The refuter agreed.'
- who: "reader-68"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateProof (IWhitelistable_ECDSA.sol:111-112) only compares ecrecover with slot-4 signer; sales paused (state 0) but owner (nonce 198) can reopen via setPauseState and rotate via setWhitelist"
  claims: "42f5c9d3aa815d94058f7d70f6ed7d57f9ba9e5f75c3f7bcccc9ce6bdc1bd75e"
related: []
---

## What happens

Spirit Gates sells allowlist mints only with a proof that ecrecover traces to one stored signer; no ERC-1271 path. If that signer's account takes real code, these mints fail; an EIP-7702 delegation keeps working. Sales are paused at the block; the live owner can reopen them and replace the signer.

## Evidence

- [_validateProof](https://etherscan.io/address/0x19b436638d31bf38ba33924e6e25f8ce2a764a52#code) accepts a mint proof only if ecrecover returns the stored signer.
- [setPauseState and setWhitelist](https://etherscan.io/address/0x19b436638d31bf38ba33924e6e25f8ce2a764a52#code) let the owner reopen the paused sales and replace the signer; 2,377 of 6,000 tokens are left.
- [An allowlist mint in 2022](https://etherscan.io/tx/0xe911a6658c26efdadf7d779b2dab4dd8759075299f66f69c4ba59e508bd9e2e5) used a proof that still verifies against the stored signer.

## Reviewer notes

### Mechanism

mintPrivate, mintWaitlist and claimDualSouls (NFT721.sol 464, 491, 516) run the isWhitelisted modifier: checkWhitelistAllowance reverts if _adminSigner is unset or the allotment is used, and _validateProof (IWhitelistable_ECDSA.sol 109-113) hashes (list id, allotment, buyer), calls ecrecover and compares with _adminSigner (slot 4, 0xb75c...1dfd, an account with no code and nonce 0). mintPrivate and claimDualSouls need pause state 2 or 3, mintWaitlist state 3 (lines 222-226; IPausable 40-45); the state is 0 (paused). setPauseState (784) and setWhitelist (845) are onlyOwner; the owner 0x4a5a...22c0 is an account with no code and 198 sent transactions. Supply left for sale: maxSupply 6,000 (slot 10) minus reserve 0 (slot 7) minus 3,623 minted = 2,377.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for the signer: _validateProof only compares the ecrecover result (lines 109-113).
- Ruled out: a path closed for good: the pause has a setter, setPauseState, callable by the owner, a live account with 198 sent transactions; the signer is set and a 2022 proof still verifies against it.
- Ruled out: a direct path for the same act: mintPublic needs no signature but is a public sale on other terms (state 1, at most 5 per transaction), also paused; airdrop is owner-only and capped by the reserve, which is 0 and has no setter.
- Ruled out: a rated issue: the code passes all gas to ecrecover (no fixed gas) and no replay is recorded for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
