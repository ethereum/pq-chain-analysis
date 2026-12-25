---
id: elefreneth-f05b722b-fixed-signer
format: 2
title: Staked Elefren NFTs lock if the fixed unstake signer takes real code
status: confirmed
severity: CRITICAL
justification: Holders submit the project's unstake signature and lose; the key is fixed and only its account can vouch.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf05b722b9f12f80aa00acad5d552efbb24c00927'
  name: ElefrenETH
  code: verified
  code_url: https://etherscan.io/address/0xf05b722b9f12f80aa00acad5d552efbb24c00927#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0c64a9550739b95bb98390593b2f0579c0cd3b05'
value:
  usd: 469
  whose: operator
  basis: held
activity:
  txs_90d: 6
impact: funds-locked
unfixed: third-party
action: Unstake every staked Elefren NFT with the project's signature before the unstake signer's account takes real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf05b722b9f12f80aa00acad5d552efbb24c00927'
  file: contracts/ElefrenETH.sol
  line: 213
  has: assert(ECDSA.recover(message, _signature) == signatureAddress);
  says: the unstake signature is recovered with ECDSA and must equal signatureAddress
  for:
  - evidence-1
  - justification
  - what
- id: unstake
  source: '0xf05b722b9f12f80aa00acad5d552efbb24c00927'
  file: contracts/ElefrenETH.sol
  lines:
  - 194
  - 195
  has: _validSignature(msg.sender, tokenId, _nonce, _signature)
  says: unstake runs the signature check
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  source: '0xf05b722b9f12f80aa00acad5d552efbb24c00927'
  file: contracts/ElefrenETH.sol
  line: 32
  has: address signatureAddress = address(0x109491702DC66B91E5FAD7d586889679a86A8B76);
  says: the signer is set once in its declaration
  for:
  - action
  - justification
  - what
- id: slot
  storage: '0xf05b722b9f12f80aa00acad5d552efbb24c00927'
  slot: '0x14'
  is: '0x000000000000000000000000109491702dc66b91e5fad7d586889679a86a8b76'
  says: the stored signer at the block is still the deployment key
  for:
  - action
  - justification
  - what
- id: signercode
  code: '0x109491702dc66b91e5fad7d586889679a86a8b76'
  is: empty
  says: the signer has no code at the block
  for:
  - notes
- id: signernonce
  nonce: '0x109491702dc66b91e5fad7d586889679a86a8b76'
  is: 0
  says: the signer has never sent a transaction
  for:
  - notes
- id: notransfer
  source: '0xf05b722b9f12f80aa00acad5d552efbb24c00927'
  file: contracts/ERC721NES.sol
  lines:
  - 143
  - 146
  has: You can not transfer a staked token
  says: a staked token cannot be transferred
  for:
  - evidence-2
  - what
- id: staked
  call: '0xf05b722b9f12f80aa00acad5d552efbb24c00927'
  fn: tokenToIsStaked(uint256)(bool)
  args:
  - 1553
  is: true
  says: token 1553 is staked at the block
  for:
  - evidence-2
  - what
- id: controller
  call: '0xf05b722b9f12f80aa00acad5d552efbb24c00927'
  fn: stakingController()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no staking controller is set, so the controller unstake path is closed
  for:
  - what
- id: withdraw
  source: '0xf05b722b9f12f80aa00acad5d552efbb24c00927'
  file: contracts/ElefrenETH.sol
  line: 263
  has: function withdrawFunds() external onlyOwner {
  says: the ETH held is the owner's to withdraw
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf05b722b9f12f80aa00acad5d552efbb24c00927'
  is: 260000000000000000
  says: the contract holds 0.26 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f05b722b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ElefrenEth staking: unstake accepts only a signature from a signer fixed in code (no setter, not
    upgradeable); staked tokens cannot be transferred and the staking controller is zero, so a migrated signer locks
    them. Moved from rotate-signer-before-migrating to fixed-signer (PQ-17), INFORMATIONAL, funds-locked. The old
    row wrongly treated the owner as the signer. Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: unstake's _validSignature (ElefrenETH.sol:213) needs ECDSA.recover == signatureAddress, set only at line 32; stakingController is zero and _setStakingController is never called"
  claims: "0f122133737369cd38424d249432618f4d5cc296c33e89151dafd45fba34029f"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: unstake requires ECDSA.recover == signatureAddress (ElefrenETH.sol:213), set only at line 32; controller is zero; token 1553 is staked and untransferable; holders cannot make the signer vouch"
  claims: "2cf92f0d57cf494150a7b038a3f1ccbfcc5e48560f314df990beb88cecbe2c87"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 11 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "4a8544e30ad9499a07bbb455f22fc8d00437f9c138b675685b8577c47b562c65"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 11 checks and header facts re-ran ok, no other card covers this issue; the owner can withdraw only the ETH, while holders' staked NFTs stay locked: CRITICAL by R3/R4."
  claims: "4a8544e30ad9499a07bbb455f22fc8d00437f9c138b675685b8577c47b562c65"
related: []
---

## What happens

Staked Elefren NFTs cannot be transferred; the holder unstakes by sending a signature of one project key set at deployment, and nothing replaces it. If that account takes real code, holders' NFTs stay locked: a warm signer does not help, and only the project's own account can vouch.

## Evidence

- [unstake](https://etherscan.io/address/0xf05b722b9f12f80aa00acad5d552efbb24c00927#code) requires that the signature recovers with ECDSA to the fixed signatureAddress.
- [The contract](https://etherscan.io/address/0xf05b722b9f12f80aa00acad5d552efbb24c00927#code) refuses every transfer of a staked token; token 1553 is staked.

## Reviewer notes

### Mechanism

unstake (ElefrenETH.sol lines 194-208) runs the _validSignature modifier (lines 211-215), which hashes (msg.sender, tokenId, nonce) and asserts that ECDSA.recover of the signature equals signatureAddress. signatureAddress is set in its declaration (line 32) to 0x1094...8B76 and is written nowhere else; storage slot 20 holds that address at the block. ERC721NES.transferFrom and both safeTransferFrom (lines 138-181) require the token not to be staked. The only other unstake path, unstakeFromController, needs msg.sender == stakingController, which is the zero address and has no setter that this contract calls. The contract is not a proxy and is not upgradeable. So a staked token leaves the staked state only with a signature of that one key; if its account takes real code, recovery fails and the token cannot be unstaked or transferred. The signer has no code and has never sent a transaction at the block (nonce 0), so it is presumed live. The owner (an account with nonce 69) can withdraw the 0.26 ETH the contract holds through withdrawFunds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _validSignature calls ECDSA.recover only (line 213).
- Ruled out: a setter for signatureAddress: the variable appears only at lines 32 and 213; Ownable functions change only the owner.
- Ruled out: the staking controller path: stakingController() is the zero address and ElefrenETH never calls _setStakingController.
- Ruled out: a key already unusable: the signer has no code and nonce 0 at the block.
- Ruled out: a rated issue: nothing fails under EIP-8151 with nobody migrating; ECDSA.recover forwards all gas and the dossier lists no replays.
- Ruled out: the owner's role: owner() is not compared with any recovered address, so the old rule that placed the owner as the signer was wrong.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: #3439: kept with unfixed: third-party: holders submit the fixed project signer's signature and cannot make that account vouch.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
