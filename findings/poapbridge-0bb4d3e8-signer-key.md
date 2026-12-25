---
id: poapbridge-0bb4d3e8-signer-key
format: 2
title: "POAP bridge mints badges on one stored key's forgeable signature"
status: confirmed
severity: MEDIUM
justification: "One forged key mints any badge; the owner can replace the signer by a direct call."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x0bb4d3e88243f4a057db77341e6916b0e449b158"
  name: "PoapBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0bb4d3e88243f4a057db77341e6916b0e449b158#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xa7c257324b69406964622cdd981db832d6370082"
value:
  usd: 20
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a bridge that checks a post-quantum signature and make it the POAP contract's minter."
evidence_level: source
checks:
- id: "recover"
  source: "0x0bb4d3e88243f4a057db77341e6916b0e449b158"
  file: "contracts/PoapBridge.sol"
  line: 184
  has: "return message.recover(_signature) == validSigner;"
  says: "the signature is recovered with ECDSA and must equal the stored validSigner"
  for: [what, evidence-1, justification, action]
- id: "mint"
  source: "0x0bb4d3e88243f4a057db77341e6916b0e449b158"
  file: "contracts/PoapBridge.sol"
  line: 212
  has: "require(isValidSignature(eventId, tokenId, receiver, expirationTime, signature), \"Invalid signature\");"
  says: "mintToken requires a valid signature before it mints"
  for: [what, evidence-1, justification]
- id: "rotate"
  source: "0x0bb4d3e88243f4a057db77341e6916b0e449b158"
  file: "contracts/PoapBridge.sol"
  lines: [150, 153]
  has: "function setValidSigner(address _validSigner) external onlyOwner {"
  says: "the owner replaces the signer with setValidSigner"
  for: [evidence-3, justification]
- id: "signer"
  call: "0x0bb4d3e88243f4a057db77341e6916b0e449b158"
  fn: "validSigner()(address)"
  is: "0xFd008299CCCd1287B2D7E51A63fBbe52C45Da255"
  says: "the stored signer key at the block"
  for: [what, evidence-1]
- id: "owner"
  call: "0x0bb4d3e88243f4a057db77341e6916b0e449b158"
  fn: "owner()(address)"
  is: "0xa7c257324B69406964622cDD981dB832D6370082"
  says: "the owner that can replace the signer"
  for: [evidence-3]
- id: "paused"
  call: "0x0bb4d3e88243f4a057db77341e6916b0e449b158"
  fn: "paused()(bool)"
  is: "false"
  says: "minting is not paused at the block"
  for: [notes]
- id: "admin"
  call: "0x22c1f6050e56d2876009903609a2cc3fef83b415"
  fn: "isAdmin(address)(bool)"
  args: ["0x0bb4d3e88243f4a057db77341e6916b0e449b158"]
  is: "true"
  says: "the bridge is an admin of the POAP contract, so its mints go through"
  for: [what, evidence-1, action]
- id: "recent"
  tx: "0x8a662e9d6079eda5397ca576d8c67989ca16474b5108d5e385ec0c17ffee5722"
  to: "0x0bb4d3e88243f4a057db77341e6916b0e449b158"
  ok: true
  says: "a signed mint succeeded in block 25,648,542"
  for: [evidence-2]
- id: "set-signer"
  call: "0x0bb4d3e88243f4a057db77341e6916b0e449b158"
  data: "0x12d8b6590000000000000000000000000000000000000000000000000000000000000001"
  from: "0xa7c257324b69406964622cdd981db832d6370082"
  is: "0x"
  says: "the owner can store another signer"
  for: [evidence-3, justification]
- id: "set-signer-other"
  call: "0x0bb4d3e88243f4a057db77341e6916b0e449b158"
  data: "0x12d8b6590000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "another account cannot"
  for: [evidence-3, justification]
- id: "signed-mint"
  call: "0x0bb4d3e88243f4a057db77341e6916b0e449b158"
  data: "0xaf68b30200000000000000000000000000000000000000000000000000000000000f423f0000000000000000000000000000000000000000000000000000000034fb5e38000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000f486570000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041a2229306108e83f8d15dac5c001ec0359cd51acdd5c122b050e0f6c8be8b229c57e35b4fc023554c3cf2854eb978a4d0687fed1859421f7c13c1ab541efb1d641b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  override: {"0x0bb4d3e88243f4a057db77341e6916b0e449b158": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000001": "0x000000000000000000000000d2431ca38735c2fd438e2caa23f094191d89675b"}}}
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "a mint of a new badge to 0x...beef, signed by a test key stored as validSigner, passes when another account sends it"
  for: [what, evidence-1, justification]
- id: "signed-mint-refused"
  call: "0x0bb4d3e88243f4a057db77341e6916b0e449b158"
  data: "0xaf68b30200000000000000000000000000000000000000000000000000000000000f423f0000000000000000000000000000000000000000000000000000000034fb5e38000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000f486570000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041a2229306108e83f8d15dac5c001ec0359cd51acdd5c122b050e0f6c8be8b229c57e35b4fc023554c3cf2854eb978a4d0687fed1859421f7c13c1ab541efb1d641b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "Invalid signature"
  says: "the same mint is refused while the stored key is the real one"
  for: [what, evidence-1]
- id: "weth"
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x0bb4d3e88243f4a057db77341e6916b0e449b158"]
  is: 12935000000000000
  says: "the bridge holds 0.012935 WETH"
  for: [whose, notes]
- id: "weth-in"
  tx: "0x003326c65b64b3315c620d7b02c9e0b119c005c3137d09ea8de5d11e0c5f0149"
  to: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  ok: true
  says: "the WETH reached the bridge in this transfer from another account, in block 15,845,740"
  for: [whose, notes]
- id: "no-erc20-out"
  bytecode: "0x0bb4d3e88243f4a057db77341e6916b0e449b158"
  has: "63a9059cbb"
  absent: true
  says: "the runtime code pushes no transfer(address,uint256) selector, so it makes no ERC-20 transfer"
  for: [notes]
- id: "no-erc20-approve"
  bytecode: "0x0bb4d3e88243f4a057db77341e6916b0e449b158"
  has: "63095ea7b3"
  absent: true
  says: "nor an approve(address,uint256)"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa28-c532-748a-bf58-95125984e053, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed-mint passes a badge mint signed by a test key stored as validSigner and signed-mint-refused refuses it otherwise; rotate and set-signer show the owner swaps the key"
  claims: "95dc153aa556f6862ee7618fd7aa798fb4b12dfbb3717c56c300155a0aefe43b"
related:
- poapbridge-0bb4d3e8-rotate-signer-before-migrating
---

## What happens

This bridge mints a POAP badge moved from another chain when one stored key signs the mint with ECDSA. A quantum attacker who derives that key can mint any badge to any address.

## Evidence

- [mintToken](https://etherscan.io/address/0x0bb4d3e88243f4a057db77341e6916b0e449b158#code) recovers the signer with ECDSA, requires the stored key and mints the badge.
- [A signed mint](https://etherscan.io/tx/0x8a662e9d6079eda5397ca576d8c67989ca16474b5108d5e385ec0c17ffee5722) went through in August 2026.
- The [owner](https://etherscan.io/address/0xa7c257324b69406964622cdd981db832d6370082) can store another key, which still signs with ECDSA.

## Reviewer notes

### Mechanism

mintToken (PoapBridge.sol 199-223) requires an unused signature that has not expired and isValidSignature (175-185): ECDSA.recover over (eventId, tokenId, receiver, expirationTime) equal to validSigner. It then calls mintToken on the POAP contract, where the bridge is an admin. A mint signed by a test key stored as validSigner passes. The 0.0129 WETH it holds came in one transfer from another account; no function of the bridge moves it, and the signed mint does not touch it. setValidSigner is the owner's; the bridge is not a proxy. Rated MEDIUM (exposure rubric, step 3): a new bridge is needed, and the owner can replace the key meanwhile.

### Checks

- eth_getCode at block 26,700,000: 9,330 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xa7c257324b69406964622cdd981db832d6370082
- Sourcify for 0x0bb4d3e88243f4a057db77341e6916b0e449b158: verified, name PoapBridge
- value at block 26,700,000: 0.00 ETH + 1 priced token = $20
- Ruled out: taking badges people already hold: the bridge mints only.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: checked by a second reader with a mint signed by a test key; whose set to users (WETH sent in by another account); MEDIUM kept.
