---
id: testpara-21f33b29-rotate-signer-before-migrating
format: 2
title: Whitelist mints of this test sale stop if its signer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code, and the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x21f33b290e688724f19bb3816311065f532ef766'
  name: TestPara
  code: verified
  code_url: https://etherscan.io/address/0xf61abd410741ddadc848591bd2c16a1af653b924#code
  proxy_of: '0xf61abd410741ddadc848591bd2c16a1af653b924'
  copies: 2
  family: 9c5b70e49a94d93644696d55458d2269
  upgradeable: 'yes'
  admin: '0x82a3d79c92ac43e679f10c69830c51fac5a13fff'
value:
  usd: 5
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the designated signer with setDesignatedSigner before moving that key's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf61abd410741ddadc848591bd2c16a1af653b924'
  file: contracts/utils/parallabsWhitelist.sol
  line: 43
  has: return ECDSAUpgradeable.recover(digest, parallabs.signature);
  says: the signer of a whitelist pass is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xf61abd410741ddadc848591bd2c16a1af653b924'
  file: contracts/TestPara.sol
  line: 125
  has: require(getSigner(_whitelist) == designatedSigner, "!Signer");
  says: a whitelist mint requires the recovered signer to be the stored designatedSigner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xf61abd410741ddadc848591bd2c16a1af653b924'
  file: contracts/TestPara.sol
  lines:
  - 279
  - 282
  has: function setDesignatedSigner(address _signer) external onlyOwner
  says: the owner can replace the designated signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: reopen
  source: '0xf61abd410741ddadc848591bd2c16a1af653b924'
  file: contracts/TestPara.sol
  lines:
  - 299
  - 301
  has: function setOG1StartTime(uint _time) external onlyOwner
  says: the owner can move a round's window
  for:
  - what
- id: signer
  call: '0x21f33b290e688724f19bb3816311065f532ef766'
  fn: designatedSigner()(address)
  is: '0x2141fc90F4d8114e8778447d7c19b5992F6A0611'
  says: the stored signer key
  for:
  - what
- id: signer-code
  code: '0x2141fc90f4d8114e8778447d7c19b5992f6a0611'
  is: empty
  says: the signer key's account has no code at the block
  for:
  - notes
- id: owner
  call: '0x21f33b290e688724f19bb3816311065f532ef766'
  fn: owner()(address)
  is: '0xb9c470a28b7500a32f604B365155539153a0f57b'
  says: the owner that can replace the signer and reopen the rounds
  for:
  - action
  - justification
  - what
- id: owner-live
  nonce: '0xb9c470a28b7500a32f604b365155539153a0f57b'
  min: 136
  says: the owner is a key that has sent 136 transactions
  for:
  - action
  - justification
  - what
- id: og1
  call: '0x21f33b290e688724f19bb3816311065f532ef766'
  fn: ogList1()(uint256,uint256,uint256,uint256,uint256)
  is:
  - 1661516916
  - 1661517916
  - 17
  - 2
  - 1000000000000000
  says: the first OG round ended at 1661517916, 2022-08-26
  for:
  - what
- id: og2
  call: '0x21f33b290e688724f19bb3816311065f532ef766'
  fn: ogList2()(uint256,uint256,uint256,uint256,uint256)
  is:
  - 1661517916
  - 1661518916
  - 17
  - 20
  - 1000000000000000
  says: the second OG round ended at 1661518916, 2022-08-26
  for:
  - what
- id: wl
  call: '0x21f33b290e688724f19bb3816311065f532ef766'
  fn: wlList()(uint256,uint256,uint256,uint256,uint256)
  is:
  - 1661519916
  - 1661520916
  - 40
  - 1
  - 2000000000000000
  says: the whitelist round ended at 1661520916, 2022-08-26
  for:
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block's time, after every round's end
  for:
  - what
- id: withdraw
  source: '0xf61abd410741ddadc848591bd2c16a1af653b924'
  file: contracts/TestPara.sol
  lines:
  - 250
  - 253
  has: function withdraw() external onlyOwner
  says: the mint payments the contract holds go to the operator's treasury on the owner's call
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x21f33b290e688724f19bb3816311065f532ef766'
  is: 3000000000000000
  says: the contract holds 0.003 ETH of mint payments
  for:
  - whose
- id: tx
  tx: '0xb2e5de9668a43b04a1926e5fbd8e608b49c24951f5bbc3f512607f8a1e7b0199'
  to: '0x21f33b290e688724f19bb3816311065f532ef766'
  ok: true
  says: a whitelist mint (selector 0xc8d4050a, ogList1Mint) succeeded at block 15,415,392
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-21f33b29, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TestPara (verified proxy): whitelist mints need the recovered signer to equal designatedSigner,
    and the owner (a live EOA) can replace it with setDesignatedSigner: migration notice, INFORMATIONAL (PQ-17),
    down from the study''s LOW. Every signed round ended in 2022 but the owner can reopen the windows, so the sale
    is dormant; the 0.003 ETH is mint payments withdrawn to the owner''s treasury (whose: operator). The refuter
    agreed. Reader: no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ogList1Mint requires the ECDSA-recovered signer to equal designatedSigner (TestPara.sol:125); owner (live EOA) has setDesignatedSigner and start/end-time setters; rounds ended Aug 2022"
  claims: "d5e75f6850df51ab3e7109d319d164e16ca756e774c3dd877613d69d8ad43a4c"
related: []
---

## What happens

This test NFT sale mints its whitelist rounds only with a pass signed by one stored key, checked with ECDSA. All rounds closed in August 2022; the owner can reopen them and replace the key. If that key's account takes real code, signed mints fail; an EIP-7702 delegation keeps working.

## Evidence

- [ogList1Mint](https://etherscan.io/address/0xf61abd410741ddadc848591bd2c16a1af653b924#code) requires the recovered signer to be designatedSigner; the owner can replace it with setDesignatedSigner.
- [A whitelist mint in 2022](https://etherscan.io/tx/0xb2e5de9668a43b04a1926e5fbd8e608b49c24951f5bbc3f512607f8a1e7b0199) succeeded with a signed pass.

## Reviewer notes

### Mechanism

The proxy runs TestPara. ogList1Mint, ogList2Mint and wlListMint (TestPara.sol lines 125, 160, 197) require getSigner(_whitelist) == designatedSigner; getSigner hashes (userAddress, listType) with EIP-712 and recovers with ECDSAUpgradeable.recover (parallabsWhitelist.sol line 43), which calls ecrecover. setDesignatedSigner (lines 279-282, onlyOwner) replaces the key. The owner at the block is an EOA with 136 transactions. Every round window ended in August 2022 (end times 1661518916 and 1661520916 against a block time of 1794969479), and the pause flag is off; the owner's setters (setOG1StartTime and the others, lines 299-345) can reopen them. publicMint needs no signature but is a separate round. withdraw sends the balance to the treasury on the owner's call.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: getSigner only calls ECDSA recover (parallabsWhitelist.sol lines 41-44).
- Ruled out: an unset or contract key: designatedSigner is 0x2141fc90f4d8114e8778447d7c19b5992f6a0611, an account without code at the block.
- Ruled out: a path closed for good: the windows ended, but the owner is a live EOA and can reset them with its setters.
- Ruled out: a rated issue: no gas amount is fixed for the recovery and no replay is listed; nothing here breaks with nobody migrating.
- Ruled out: the other address running this code is a separate card; this card covers this proxy only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
