---
id: idreamer-75e40423-rotate-signer-before-migrating
format: 2
title: IDreamer free mints fail if the mint signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Free mints break only if the signer key moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x75e404231433c0993125c8cfae78e3a9f016b44f'
  name: IDreamer
  code: verified
  code_url: https://etherscan.io/address/0x75e404231433c0993125c8cfae78e3a9f016b44f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7ae7e6746b235db35bf58ea0647cc74b3e8535dc'
value:
  usd: 3084
  whose: operator
  basis: held
activity:
  txs_90d: 16
impact: liveness
action: Set a new signer with setSignerAddress before the current signer's account moves to real code, if free mints
  are reopened.
evidence_level: source
checks:
- id: recover
  source: '0x75e404231433c0993125c8cfae78e3a9f016b44f'
  file: /home/paras/impermanent/contracts/IDreamer.sol
  line: 192
  has: require(signerAddress == hashMintApproval(msg.sender, mintAllowance).toEthSignedMessageHash().recover(signature),
    "Invalid signature");
  says: freeMint recovers the approval with ECDSA and requires it to be the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x75e404231433c0993125c8cfae78e3a9f016b44f'
  file: /home/paras/impermanent/contracts/IDreamer.sol
  lines:
  - 105
  - 107
  has: function setSignerAddress(address newSignerAddress) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x75e404231433c0993125c8cfae78e3a9f016b44f'
  fn: owner()(address)
  is: '0x7ae7e6746b235db35bf58ea0647cc74b3e8535dc'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x7ae7e6746b235db35bf58ea0647cc74b3e8535dc'
  is: 78
  says: the owner has sent 78 transactions, so it is a live key
  for:
  - action
  - evidence-2
  - what
- id: signer
  call: '0x75e404231433c0993125c8cfae78e3a9f016b44f'
  fn: signerAddress()(address)
  is: '0xb44b7e7988a225f8c479cb08a63c04e0039b53ff'
  says: the stored signer at the block
  for:
  - what
- id: signercode
  code: '0xb44b7e7988a225f8c479cb08a63c04e0039b53ff'
  is: empty
  says: the signer has no code at the block
  for:
  - what
- id: freeoff
  call: '0x75e404231433c0993125c8cfae78e3a9f016b44f'
  fn: freeMintingIsActive()(bool)
  is: false
  says: free minting is off at the block
  for:
  - what
- id: supply
  call: '0x75e404231433c0993125c8cfae78e3a9f016b44f'
  fn: totalSupply()(uint256)
  is: 3333
  says: 3,333 tokens are minted
  for:
  - what
- id: max
  call: '0x75e404231433c0993125c8cfae78e3a9f016b44f'
  fn: maxTokenSupply()(uint256)
  is: 3333
  says: the supply cap is 3,333, so it is reached
  for:
  - what
- id: unlocked
  call: '0x75e404231433c0993125c8cfae78e3a9f016b44f'
  fn: isLocked()(bool)
  is: false
  says: the supply is not locked, so the owner can raise the cap
  for:
  - what
- id: setsupply
  source: '0x75e404231433c0993125c8cfae78e3a9f016b44f'
  file: /home/paras/impermanent/contracts/IDreamer.sol
  lines:
  - 82
  - 85
  has: require(!isLocked, "Locked");
  says: the owner can raise the supply cap while it is not locked
  for:
  - what
- id: states
  source: '0x75e404231433c0993125c8cfae78e3a9f016b44f'
  file: /home/paras/impermanent/contracts/IDreamer.sol
  lines:
  - 98
  - 103
  has: freeMintingIsActive = newFreeMintingIsActive;
  says: the owner can switch free minting back on
  for:
  - what
- id: withdraw
  source: '0x75e404231433c0993125c8cfae78e3a9f016b44f'
  file: /home/paras/impermanent/contracts/IDreamer.sol
  lines:
  - 114
  - 123
  has: Address.sendValue(payable(_shareholders[i]), payment);
  says: the ETH it holds is mint income that the owner pays out to the team's shareholders
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x75e404231433c0993125c8cfae78e3a9f016b44f'
  is: 1709000000000000000
  says: the contract holds 1.709 ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-75e40423, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: iDreamer (verified): freeMint accepts only an ECDSA approval from signerAddress (line 192), no
    ERC-1271 path; the owner, a live EOA (78 transactions), can replace it with setSignerAddress: migration notice,
    INFORMATIONAL (PQ-17), down from the study''s LOW. Dormant (free minting off, 3,333 cap reached) but the owner
    can raise the cap and reopen it; the 1.709 ETH is mint income paid to the team (whose: operator). The refuter
    agreed. Reader: no correction.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: freeMint requires signerAddress == recover (IDreamer.sol:192); setSignerAddress (105-107) lets the live EOA owner rotate it; free minting off, supply 3333/3333, isLocked false on the node"
  claims: "b252623c2dd9e3ab364f3e76890cadc0f83c340ab78554f460800f14ebe3e8fe"
related: []
---

## What happens

IDreamer gives free NFT mints to wallets that show an ECDSA approval from its stored signer. Free minting is off and all 3,333 tokens are minted; the owner can raise the supply and reopen it. If the signer's account takes real code, every approval fails; an EIP-7702 delegation keeps working.

## Evidence

- [freeMint](https://etherscan.io/address/0x75e404231433c0993125c8cfae78e3a9f016b44f#code) requires the recovered address to equal signerAddress.
- The [owner](https://etherscan.io/address/0x7ae7e6746b235db35bf58ea0647cc74b3e8535dc) can replace the signer with setSignerAddress.

## Reviewer notes

### Mechanism

freeMint (lines 189-197) requires freeMintingIsActive, that the caller has not claimed, and that ECDSA recover of the eth-signed hash of (caller, mintAllowance) equals signerAddress; it then mints mintAllowance tokens via _mintMultiple, which caps at maxTokenSupply (line 200). setSignerAddress (lines 105-107, onlyOwner) replaces the signer. At the block free minting is off, totalSupply equals maxTokenSupply (3,333), and isLocked is false, so the owner (an account with nonce 78, no code) can raise the supply with setMaxTokenSupply and reopen free mints with setMintingStates. The signer 0xb44b...53ff has no code and has sent no transaction.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: freeMint uses only ECDSA recover (line 192).
- Ruled out: path closed for good: the owner is a live account and isLocked is false, so supply and free minting can be reopened (lines 82-85, 98-103).
- Ruled out: a direct path: ownerMint (lines 136-138) lets the owner mint to any address without a signature, so the owner can still give tokens if the signer is lost.
- Ruled out: a rated issue: the dossier lists no replays and no recoveries in the latest traced transactions; no fixed gas amount appears in the verified source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
