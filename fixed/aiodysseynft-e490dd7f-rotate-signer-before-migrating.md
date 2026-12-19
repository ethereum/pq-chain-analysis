---
id: aiodysseynft-e490dd7f-rotate-signer-before-migrating
format: 2
title: AI Odyssey NFT mint signer needs ERC-1271 once its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Mints stop if a future signer takes real code without ERC-1271; the owner can then name a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe490dd7fe9491d48c11f786c00d44a472bf336a2'
  name: AIOdysseyNFT
  code: verified
  code_url: https://etherscan.io/address/0xe490dd7fe9491d48c11f786c00d44a472bf336a2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x678578dcd2436a70b42301826dc65466f79460cf'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Give any signer you set an ERC-1271 answer in its new code, or replace it with updateSigner, before it moves
  to real code.
evidence_level: source
checks:
- id: checkuri
  source: '0xe490dd7fe9491d48c11f786c00d44a472bf336a2'
  file: AIOdysseyNFT.sol
  line: 3209
  has: if (!SignatureChecker.isValidSignatureNow(signer, uriHash, signature)) revert InvalidUri();
  says: a mint's URI must be signed by the stored signer, checked by SignatureChecker
  for:
  - evidence-1
  - justification
  - what
- id: sigcheck
  source: '0xe490dd7fe9491d48c11f786c00d44a472bf336a2'
  file: AIOdysseyNFT.sol
  line: 3038
  has: ECDSA.tryRecover(hash, signature);
  says: SignatureChecker tries ECDSA recovery first
  for:
  - action
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0xe490dd7fe9491d48c11f786c00d44a472bf336a2'
  file: AIOdysseyNFT.sol
  lines:
  - 3043
  - 3044
  has: abi.encodeWithSelector(IERC1271.isValidSignature.selector, hash, signature)
  says: if recovery does not match, it asks the signer through ERC-1271 with the full signature
  for:
  - what
- id: zero
  source: '0xe490dd7fe9491d48c11f786c00d44a472bf336a2'
  file: AIOdysseyNFT.sol
  lines:
  - 2922
  - 2924
  has: return (address(0), RecoverError.InvalidSignature);
  says: a recovery of the zero address is an error, so a zero signer never matches by ECDSA
  for:
  - what
- id: signer
  call: '0xe490dd7fe9491d48c11f786c00d44a472bf336a2'
  fn: signer()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no signer is set at the block
  for:
  - evidence-2
  - what
- id: supply
  call: '0xe490dd7fe9491d48c11f786c00d44a472bf336a2'
  fn: totalSupply()(uint256)
  is: 0
  says: no token exists at the block
  for:
  - evidence-2
  - what
- id: rotate
  source: '0xe490dd7fe9491d48c11f786c00d44a472bf336a2'
  file: AIOdysseyNFT.sol
  lines:
  - 3219
  - 3222
  has: function updateSigner(address newSigner) external onlyOwner {
  says: the owner replaces the signer with updateSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercall
  call: '0xe490dd7fe9491d48c11f786c00d44a472bf336a2'
  data: '0xa7ecd37e000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x678578dcd2436a70b42301826dc65466f79460cf'
  is: 0x
  says: the owner's updateSigner call succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: stranger
  call: '0xe490dd7fe9491d48c11f786c00d44a472bf336a2'
  data: '0xa7ecd37e000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone else's updateSigner call reverts
  for:
  - notes
- id: ownercode
  code: '0x678578dcd2436a70b42301826dc65466f79460cf'
  is: empty
  says: the owner is an account with no code
  for:
  - notes
- id: ownernonce
  nonce: '0x678578dcd2436a70b42301826dc65466f79460cf'
  is: 11
  says: the owner has sent 11 transactions
  for:
  - notes
- id: minter
  call: '0x03850668238a268f32a8523358eb40b18fc818c4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xe490dd7fe9491d48c11f786c00d44a472bf336a2'
  is: true
  says: this contract may mint the AINFT airdrop token
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-e490dd7f, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-132, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AIOdysseyNFT mints only with a signature from one stored signer, checked by OpenZeppelin SignatureChecker
    (ECDSA first, then ERC-1271), so a signer whose account takes real code keeps working only if that code answers
    ERC-1271. Dormant at the block: signer() is zero and nothing is minted, but the owner, a live account without
    code, can set one with updateSigner. PQ-17 migration notice, re-rated from LOW to INFORMATIONAL. The refuter
    agreed; no corrections.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: safeMint->checkUri (AIOdysseyNFT.sol:3209) needs SignatureChecker for the stored signer, zero at the block; onlyOwner updateSigner (3219) rotates it, owner EOA call succeeds"
  claims: "0d9a3a5000795a8d6ba17a9d3f65d345237a76ac4bcc5a6765eb811b18b7cad2"
related: []
---

## What happens

The AI Odyssey NFT mints only with a signature from one stored signer, tried as ECDSA first, then ERC-1271. No signer is set at the block, so no mint passes and no token exists; the owner can set one. A signer that later takes real code without ERC-1271 stops all mints until the owner replaces it.

## Evidence

- [safeMint](https://etherscan.io/address/0xe490dd7fe9491d48c11f786c00d44a472bf336a2#code) accepts a token URI only if SignatureChecker validates it for the stored signer.
- [The contract](https://etherscan.io/address/0xe490dd7fe9491d48c11f786c00d44a472bf336a2#readContract) has no signer set (zero address) and no tokens minted; its owner can call updateSigner.

## Reviewer notes

### Mechanism

safeMint (line 3183) calls checkUri (lines 3206-3211), which hashes the URI as an Ethereum signed message and requires SignatureChecker.isValidSignatureNow(signer, hash, signature) (line 3209). That OpenZeppelin helper tries ECDSA.tryRecover first (line 3038) and, if the recovered address is not the signer, calls isValidSignature (ERC-1271) on the signer with the full signature (lines 3043-3048). Under EIP-8151 a signer whose account has real code is not recovered, so only an ERC-1271 answer from its new code keeps mints working; an EIP-7702 delegation still recovers. At the block signer() is the zero address: tryRecover returns an error for a zero recovery (lines 2922-2924) and a call to the zero address returns no data, so no mint can pass today. updateSigner (lines 3219-3223) is onlyOwner; the owner is an account with no code (nonce 11) and its updateSigner call succeeds at the block, while a stranger's reverts. Each mint also mints AINFT airdrop tokens to the minter, as this contract holds MINTER_ROLE on that token.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: path closed for good: the signer is unset, but the live owner can set one with updateSigner (the call from the owner succeeds at the block), so the path is dormant, not closed.
- Ruled out: an effect without migration: no fixed gas reaches the recovery (ECDSA.tryRecover calls ecrecover with all gas), and no signature someone else holds is checked later; signatures are used in the same mint call.
- Ruled out: a direct path: safeMint has no route without the signer's signature; the owner has no mint function on this contract.
- Ruled out: the owner migrating: owner functions are direct calls checked against msg.sender, with no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
