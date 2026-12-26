---
id: dvn-8bd47cbd-dvn-ecdsa-signers
format: 2
title: 'LayerZero DVN verifies packets on one ECDSA key a quantum attacker could forge'
status: confirmed
severity: MEDIUM
justification: "Forged with three others, it releases $2.5 billion; Ethena and a second owner would each have to switch."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x8bd47cbd47980cc6f3f8451fa7586548014b10db"
  name: "DVN"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8bd47cbd47980cc6f3f8451fa7586548014b10db#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 2501823542
  whose: users
  basis: escrow
activity:
  txs_90d: 9724
  last:
impact: funds-loss
action: "Deploy a verifier that checks post-quantum signatures, and ask the applications that use this one to switch to it."
evidence_level: executed
checks:
- id: recover
  source: '0x8bd47cbd47980cc6f3f8451fa7586548014b10db'
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
  has: '(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);'
  says: each signature slice is checked with ECDSA.tryRecover
  for: [what, evidence-1, justification, action]
- id: length
  source: '0x8bd47cbd47980cc6f3f8451fa7586548014b10db'
  file: contracts/uln/dvn/MultiSig.sol
  line: 94
  has: 'if (_signatures.length != uint256(quorum) * 65) {'
  says: the signatures must be exactly quorum 65-byte signatures
  for: [evidence-1]
- id: committee
  source: '0x8bd47cbd47980cc6f3f8451fa7586548014b10db'
  file: contracts/uln/dvn/MultiSig.sol
  line: 108
  has: 'if (!isSigner(currentSigner)) return (false, Errors.SignerNotInCommittee);'
  says: a recovered signer must be in the committee
  for: [what]
- id: ecrecover
  source: '0x8bd47cbd47980cc6f3f8451fa7586548014b10db'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: 'address signer = ecrecover(hash, v, r, s);'
  says: recovery uses the ecrecover precompile (secp256k1)
  for: [what, evidence-1, justification]
- id: quorum-admin
  source: '0x8bd47cbd47980cc6f3f8451fa7586548014b10db'
  file: contracts/uln/dvn/DVN.sol
  line: 137
  has: 'function quorumChangeAdmin(ExecuteParam calldata _param) external {'
  says: anyone may call quorumChangeAdmin
  for: [notes]
- id: grant-admin
  source: '0x8bd47cbd47980cc6f3f8451fa7586548014b10db'
  file: contracts/uln/dvn/DVN.sol
  line: 159
  has: '_grantRole(ADMIN_ROLE, abi.decode(_param.callData, (address)));'
  says: a signed quorumChangeAdmin grants the admin role to the address it names
  for: [notes]
- id: execute-gate
  source: '0x8bd47cbd47980cc6f3f8451fa7586548014b10db'
  file: contracts/uln/dvn/DVN.sol
  line: 176
  has: 'function execute(ExecuteParam[] calldata _params) external onlyRole(ADMIN_ROLE) {'
  says: execute is open to admins only
  for: [notes]
- id: set-signer
  source: '0x8bd47cbd47980cc6f3f8451fa7586548014b10db'
  file: contracts/uln/dvn/DVN.sol
  line: 104
  has: 'function setSigner(address _signer, bool _active) external onlySelf {'
  says: signer changes are onlySelf and take an address
  for: [action, justification]
- id: signer-list
  call: '0x8bd47cbd47980cc6f3f8451fa7586548014b10db'
  fn: getSigners()(address[])
  is:
  - '0x6a2fd45c6d6070ed25e5cd7d7142b9a54afeba5a'
  says: the signer set is one address
  for: [what, notes]
- id: live-execute
  tx: '0x2d1f8e09590af6c049ce08206d2adefca3449df616823a1c4f48438b91cb6f7c'
  to: '0x8bd47cbd47980cc6f3f8451fa7586548014b10db'
  ok: true
  says: an execute call carrying the signer's signature succeeded recently
  for: [notes]
- {"id": "same-signer", "call": "0xf9d2c0915cac4c75b7ae359089333c8ac258e12c", "fn": "isSigner(address)(bool)", "args": ["0x6a2fd45c6d6070ed25e5cd7d7142b9a54afeba5a"], "is": true, "says": "the same key signs for DVN 0xf9d2c091", "for": ["notes"]}
- {"id": "admin-role", "call": "0x8bd47cbd47980cc6f3f8451fa7586548014b10db", "fn": "hasRole(bytes32,address)(bool)", "args": ["0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775", "0xb52fa54fc261398058c3ac7b8dd442d7d8b9f0b6"], "is": true, "says": "the deployer 0xb52fa54f holds ADMIN_ROLE", "for": ["notes"]}
- id: withdraw-token
  source: '0x8bd47cbd47980cc6f3f8451fa7586548014b10db'
  file: contracts/Worker.sol
  line: 127
  has: 'function withdrawToken(address _token, address _to, uint256 _amount) external onlyRole(ADMIN_ROLE) {'
  says: admins can withdraw any token or native ETH from the DVN
  for: [justification, notes]
- id: "quorum"
  call: "0x8bd47cbd47980cc6f3f8451fa7586548014b10db"
  fn: "quorum()(uint64)"
  is: 1
  says: "one signature is enough"
  for: [what, evidence-1, justification, notes]
- id: "size"
  call: "0x8bd47cbd47980cc6f3f8451fa7586548014b10db"
  fn: "signerSize()(uint64)"
  is: 1
  says: "the signer list has 1 address"
  for: [what, notes]
- id: "config-5d3a-30102"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000005d3a1ff2b6bab83b63cd9ad0787074081a52ef340000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000008bd47cbd47980cc6f3f8451fa7586548014b10db0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000394fe81886baf6e2d5bee37ffa24b07133c320c6000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "Ethena's USDe adapter, endpoint 30102: 2 verifiers required, this one among them; 2 of 3 optional"
  for: [what, justification, notes, whose, evidence-2]
- id: "held-5d3a"
  call: "0x4c9edd5852cd905f086c759e8383e09bff1e68b3"
  fn: "balanceOf(address)(uint256)"
  args: ["0x5d3a1ff2b6bab83b63cd9ad0787074081a52ef34"]
  is: 2373375768384791471165449406
  says: "Ethena's USDe adapter holds 2,373,375,768.38 USDe"
  for: [what, justification, notes, whose, evidence-2]
- id: "release-5d3a"
  call: "0x5d3a1ff2b6bab83b63cd9ad0787074081a52ef34"
  data: "0x13137d6500000000000000000000000000000000000000000000000000000000000075960000000000000000000000005d3a1ff2b6bab83b63cd9ad0787074081a52ef34000000000000000000000000000000000000000000000000000000e8d4a51000070707070707070707070707070707070707070707070707070707070707070700000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000028000000000000000000000000111111111111111111111111111111111111111100086e929b97d5170000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1a44076050125825900e736c501f859c50fe728c"
  is: "0x"
  says: "one delivered message from endpoint 30102 pays its whole balance to an account it names"
  for: [what, justification, notes, whose, evidence-2]
- id: "config-211c-30102"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000211cc4dd073734da055fbf44a2b4667d5e5fe5d20000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000008bd47cbd47980cc6f3f8451fa7586548014b10db0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000394fe81886baf6e2d5bee37ffa24b07133c320c6000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "Ethena's sUSDe adapter, endpoint 30102: 2 verifiers required, this one among them; 2 of 3 optional"
  for: [what, justification, notes, whose, evidence-3]
- id: "held-211c"
  call: "0x9d39a5de30e57443bff2a8307a4256c8797a3497"
  fn: "balanceOf(address)(uint256)"
  args: ["0x211cc4dd073734da055fbf44a2b4667d5e5fe5d2"]
  is: 101885480407291000000000000
  says: "Ethena's sUSDe adapter holds 101,885,480.41 sUSDe"
  for: [what, justification, notes, whose, evidence-3]
- id: "release-211c"
  call: "0x211cc4dd073734da055fbf44a2b4667d5e5fe5d2"
  data: "0x13137d650000000000000000000000000000000000000000000000000000000000007596000000000000000000000000211cc4dd073734da055fbf44a2b4667d5e5fe5d2000000000000000000000000000000000000000000000000000000e8d4a51000070707070707070707070707070707070707070707070707070707070707070700000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000028000000000000000000000000111111111111111111111111111111111111111100005caa0fde10fb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1a44076050125825900e736c501f859c50fe728c"
  is: "0x"
  says: "one delivered message from endpoint 30102 pays its whole balance to an account it names"
  for: [what, justification, notes, whose, evidence-3]
- id: "delegate-5d3a"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x5d3a1ff2b6bab83b63cd9ad0787074081a52ef34"]
  is: "0xe8dc0fab349ea169283c48ccfd09d797e6db7c94"
  says: "the account that can change the settings of Ethena's USDe adapter"
  for: [justification, action, notes]
- id: "drop-5d3a"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000005d3a1ff2b6bab83b63cd9ad0787074081a52ef34000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000394fe81886baf6e2d5bee37ffa24b07133c320c6000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  from: "0xe8dc0fab349ea169283c48ccfd09d797e6db7c94"
  is: "0x"
  says: "that account can set a configuration without this verifier"
  for: [justification, action, notes]
- id: "drop-other-5d3a"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000005d3a1ff2b6bab83b63cd9ad0787074081a52ef34000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000394fe81886baf6e2d5bee37ffa24b07133c320c6000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xc4c52593"
  says: "the same call from another account is refused"
  for: [justification, action, notes]
- id: "config-usdm"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000ec2af1c8b110a61fd9c3fa6a554a031ca994392600000000000000000000000000000000000000000000000000000000000076be"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000012c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000008bd47cbd47980cc6f3f8451fa7586548014b10db0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000394fe81886baf6e2d5bee37ffa24b07133c320c6000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "the USDm token, endpoint 30398: this verifier is required"
  for: [justification, notes]
- id: "owner-usdm"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xec2af1c8b110a61fd9c3fa6a554a031ca9943926"]
  is: "0xbcfc599bcf30063b5d371a95af7b17c07b95c178"
  says: "a different account controls those settings"
  for: [justification, notes]
- id: "price-usde"
  call: "0xa569d910839ae8865da8f8e70fffb0cba869f961"
  fn: "latestAnswer()(int256)"
  is: 99981558
  says: "the USDe price used, 8 decimals"
  for: [notes]
- id: "price-susde"
  call: "0xff3bc18ccbd5999ce63e788a1c250a88626ad099"
  fn: "latestAnswer()(int256)"
  is: 126500333
  says: "the sUSDe price used, 8 decimals"
  for: [notes]
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MultiSig.sol:94-108 recovers signers with ECDSA.tryRecover/ecrecover; the quorum and committee are 1 key, and ENAOFTAdapter's config for eid 30367 requires this DVN"
  claims: "a20891a5ad1c1c65e84fac6c4fce75312c9b30250ba2d05cb30b599354393279"
- who: "CPerezz:01a257fe, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: quorum()=1, signerSize()=1, ecrecover path and open quorumChangeAdmin verified; live-execute tx at block 26,585,815 and ReceiveUln302 config requiring this DVN settle liveness."
  claims: "443966e3bc2cce02abab643b02dfd1c8483f4eb557add04f5f68b3e4da6e5ea1"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM holds: the applications that require it hold $2,501,823,542, read at the block, and a delivered message pays out. The settings and the switch by the owner re-ran at block 26,700,000."
  claims: "e6c525d5b64d8a604ef3c18513c7b846b0f93d227915e38d63245aff6aa9b38b"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM holds: the applications that require it hold $2,501,823,542, read at the block, and a delivered message pays out. The settings and the switch by the owner re-ran at block 26,700,000."
  claims: "a2a8c94408dcfcca5a7952cab395f99e9839e2f7ea1e71ddfa24514eb274f00a"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 28 checks and the header facts re-ran ok at the card's block. The text changed since its last outside confirmation names the applications' owners as the fix, each backed by its own uses and owner checks: two application owners (Ethena and one more), with the $2.5 billion it helps release read as escrow at block 26,700,000. No LayerZero verifier checks post-quantum signatures today, so each owner switching needs a new verifier first; MEDIUM holds (several owners, a new deployment)."
  claims: "a2a8c94408dcfcca5a7952cab395f99e9839e2f7ea1e71ddfa24514eb274f00a"
related: []
---

## What happens

This LayerZero verifier approves a message on one ECDSA signature. Ethena's USDe and sUSDe adapters, which hold $2.5 billion, require it. A quantum attacker who forges it with three other verifiers can fake the messages that take these funds.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x8bd47cbd47980cc6f3f8451fa7586548014b10db#code) recovers each signer with ECDSA; one signature is enough.
- [Ethena's USDe adapter](https://etherscan.io/address/0x5d3a1ff2b6bab83b63cd9ad0787074081a52ef34) holds 2.37 billion USDe and pays it out on a message that this verifier, LayerZero Labs and two of three others approve.
- [Ethena's sUSDe adapter](https://etherscan.io/address/0x211cc4dd073734da055fbf44a2b4667d5e5fe5d2) holds 101.9 million sUSDe under the same settings.

## Reviewer notes

### Mechanism

DVN.execute (ADMIN_ROLE, DVN.sol line 176) checks MultiSig.verifySignatures: exactly quorum x 65 bytes (line 94), each slice recovered with ECDSA.tryRecover (line 104), signers ascending and in the stored set (108). It then makes the signed call, in practice ReceiveUln302.verify. setSigner is onlySelf and takes an address, so new signers are ECDSA keys too. Quorum 1 of 1.

The same key (0x6a2fd45c) signs for all three Canary verifiers: Canary (0xa4fe5a5b), Canary Sponsored (0xf9d2c091) and Canary Subsidized (0x8bd47cbd). 

Forged together with it: LayerZero Labs (0x589dedbd) and two of Horizen (0x38027580), StablecoinX (0x394fe818) and Twinstake (0xa59ba433).

Ethena's ENA adapter (0x58538e6a) requires it too, but ENA has no price in tools/tokens.json, so value.usd leaves it out.

Rated MEDIUM (exposure rubric, step 3; #5229): Ethena's account (0xe8dc0fab) and the owner of the USDm token (0xec2af1c8, owner 0xbcfc599b) would each have to switch.

### Checks

- State at block 26,700,000. Not a proxy; the verifier holds no ETH.
- Applications read: every one with its own LayerZero settings or a delivered message that holds $1,000 or more in priced tokens; settings of every connected chain.
- value.usd: what the 2 applications hold that require this verifier and pay out on a message, at the prices of tools/tokens.json.
- One delivered message was simulated for each; the ones named above are in the checks.
- txs_90d: distinct transactions in XATU traces, blocks 26,052,000 to 26,700,000.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #403; proposed MEDIUM.
- 2026-12-09: second reading: ECDSA verify path, quorum 1 of 1, admin path, shared signer with 0xf9d2c091, config of 0x58538e6a; rated MEDIUM at step 3 (only ECDSA keys rotate; OApps must move DVN).
- 2026-12-25: corrected for issue #5278: value from $0 held to what the applications that require it can release, with the verifiers forged with it. Rating unchanged.
