---
id: groknft-5d01a5b5-fixed-signer
format: 2
title: "GROK burned for an NFT is lost if the mint's one oracle takes real code"
status: confirmed
severity: CRITICAL
justification: "If the oracle takes real code, GROK users burned for a mint is lost; nothing replaces the oracle or returns it."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5d01a5b57494df6d1c51fe1b9b1f5b00f9ac21b4'
  name: GrokNFT
  code: verified
  code_url: https://etherscan.io/address/0x5d01a5b57494df6d1c51fe1b9b1f5b00f9ac21b4#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe1d6ed66ff895cde1ce5964a87af6024eaa9313b'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: "Have every registered burn credit minted before the oracle's account takes real code; a new oracle needs a new contract."
evidence_level: source
checks:
- id: credit
  source: "0x5d01a5b57494df6d1c51fe1b9b1f5b00f9ac21b4"
  file: "contracts/GrokNFT.sol"
  line: 309
  has: "require(msg.sender == oracle, \"Only oracle\");"
  says: "the burn registry is this contract: only the oracle records a burn as credit"
  for:
  - what
  - notes
- id: credit-use
  source: "0x5d01a5b57494df6d1c51fe1b9b1f5b00f9ac21b4"
  file: "contracts/GrokNFT.sol"
  line: 162
  has: "_applyBurnTx(burnTx, grokAmount);"
  says: "a mint against a registered burn uses its credit, after the oracle signature has passed"
  for:
  - what
  - justification
  - notes
- id: credit-left
  source: "0x5d01a5b57494df6d1c51fe1b9b1f5b00f9ac21b4"
  file: "contracts/GrokNFT.sol"
  line: 298
  has: "require(burnTxUsed[burnTx] + requiredAmount <= burnTxTotal[burnTx], \"Insufficient burn TX balance\");"
  says: "credit is GROK already burned and not yet used; no function pays it back"
  for:
  - what
  - justification
  - notes
- id: recover
  source: '0x5d01a5b57494df6d1c51fe1b9b1f5b00f9ac21b4'
  file: contracts/GrokNFT.sol
  line: 148
  has: address signer = hash.recover(signature);
  says: mint recovers the signer of the EIP-712 hash with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x5d01a5b57494df6d1c51fe1b9b1f5b00f9ac21b4'
  file: contracts/GrokNFT.sol
  line: 149
  has: require(signer == oracle, "Invalid signature");
  says: mint requires the recovered signer to be the oracle
  for:
  - evidence-1
  - justification
  - what
- id: batch
  source: '0x5d01a5b57494df6d1c51fe1b9b1f5b00f9ac21b4'
  file: contracts/GrokNFT.sol
  lines:
  - 274
  - 275
  has: require(signer == oracle, "Invalid signature");
  says: each mint of mintBatch requires the same oracle signature
  for:
  - evidence-1
  - what
- id: immutable
  source: '0x5d01a5b57494df6d1c51fe1b9b1f5b00f9ac21b4'
  file: contracts/GrokNFT.sol
  line: 35
  has: address public immutable oracle;
  says: the oracle address is immutable, fixed at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x5d01a5b57494df6d1c51fe1b9b1f5b00f9ac21b4'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, with no ERC-1271 path
  for:
  - what
- id: burn
  source: '0x5d01a5b57494df6d1c51fe1b9b1f5b00f9ac21b4'
  file: contracts/GrokNFT.sol
  line: 160
  has: require(grokToken.transferFrom(msg.sender, BURN_ADDRESS, grokAmount), "GROK burn failed");
  says: minters pay with their own GROK, burned to the dead address
  for:
  - whose
- id: oracle
  call: '0x5d01a5b57494df6d1c51fe1b9b1f5b00f9ac21b4'
  fn: oracle()(address)
  is: '0xd8309a55a1125e438410f707c8bbf289b478bd0b'
  says: the oracle key the contract trusts
  for:
  - action
  - evidence-2
  - what
- id: oraclecode
  code: '0xd8309a55a1125e438410f707c8bbf289b478bd0b'
  is: empty
  says: the oracle account has no code at the block
  for:
  - evidence-2
- id: oraclenonce
  nonce: '0xd8309a55a1125e438410f707c8bbf289b478bd0b'
  is: 186
  says: the oracle account has sent 186 transactions
  for:
  - evidence-2
- id: open
  call: '0x5d01a5b57494df6d1c51fe1b9b1f5b00f9ac21b4'
  fn: isCapsuleOpen()(bool)
  is: true
  says: the capsule is open, so mint can still be called
  for:
  - what
- id: highest
  call: '0x5d01a5b57494df6d1c51fe1b9b1f5b00f9ac21b4'
  fn: highestMintedTokenId()(uint256)
  is: 52
  says: the highest token id minted is 52
  for:
  - what
- id: "who-sends"
  source: "0x5d01a5b57494df6d1c51fe1b9b1f5b00f9ac21b4"
  file: "contracts/GrokNFT.sol"
  line: 171
  has: "_safeMint(msg.sender, tokenId);"
  says: "mint acts for its sender: minters send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-5d01a5b5, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GrokNFT (verified): mint and mintBatch accept only signatures from an oracle key fixed in the
    code, recovered with plain ecrecover and no ERC-1271 path; the owner can only set metadata. Migration notice
    (PQ-17), re-rated from MEDIUM to INFORMATIONAL. Capsule open, highest token id 52, holds 0 ETH and 0 GROK; the
    oracle is a live account without code. Refuter agreed; no corrections.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: mint and _mintSingle require signer == immutable oracle (GrokNFT.sol:148-149, 274-275, 35) with no other mint path; node shows oracle codeless and capsule open, so PQ-17 fits"
  claims: "9acd6c5c1562882725e697b5fc5e8b8dfd2b0f6873155bcac5fd8715cf002e0b"
- who: "skylenet:T-01a2bd7a-e8a0-70eb-9fba-4af11aa7fb49, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint/mintBatch oracle recovery, immutable oracle, burn/credit logic, open capsule and oracle nonce checked; fixed oracle, unfixed third-party fits."
  claims: "b11a4ccc1cd301e97aef0279333e3f6b7ba2e08f93b544174765a6e2857f0343"
related: []
---

## What happens

Users can burn GROK first, have the oracle register the burn as credit here, and then mint an NFT against it with the oracle's signature. The oracle is fixed at deployment. If its account takes real code, every mint fails, credit already burned for is lost, and users can't make the oracle vouch.

## Evidence

- [mint and mintBatch](https://etherscan.io/address/0x5d01a5b57494df6d1c51fe1b9b1f5b00f9ac21b4#code) recover the signature with ECDSA and require it to equal the immutable oracle address.
- The [oracle](https://etherscan.io/address/0xd8309a55a1125e438410f707c8bbf289b478bd0b) is an account without code that has sent 186 transactions.

## Reviewer notes

### Mechanism

mint (lines 119-186) and mintBatch through _mintSingle (lines 247-293) build an EIP-712 TokenIdAssignment hash over the token id, burn rate, nonce, caller and expiry, recover it with OpenZeppelin ECDSA.recover (the ecrecover precompile, line 139 of ECDSA.sol) and require the result to equal oracle, an immutable set in the constructor (line 107). There is no other way to mint. The minter's GROK is sent to the dead address or drawn from a burn registered by the oracle (registerBurnTx, a direct call by the oracle, which keeps working with real code). The contract is not a proxy, so the oracle cannot change. Amended text: minters need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

Rated CRITICAL: the registry is this contract's own burnTxTotal and burnTxUsed (lines 295-316). A credit is GROK a user has already burned; only a mint with the oracle's signature uses it, and nothing returns it or replaces the oracle.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an oracle with real code: the source has no isValidSignature call; ECDSA.recover only calls ecrecover.
- Ruled out: a setter for the oracle: it is immutable (line 35) and the contract is not a proxy, so no function or upgrade replaces it.
- Ruled out: a fixed gas amount: ECDSA.recover uses Solidity's ecrecover, which forwards all gas.
- Ruled out: a closed path: isCapsuleOpen is true at the block, so mint can still be called.
- Ruled out: a signature checked later for another party: each oracle signature authorises an immediate mint by the caller; nothing is held and rechecked later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: re-rated from INFORMATIONAL to CRITICAL: the burn registry's credits are GROK users already burned, usable only with the oracle's signature (the census on #6061).
