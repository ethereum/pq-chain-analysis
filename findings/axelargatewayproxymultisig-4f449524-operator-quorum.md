---
id: axelargatewayproxymultisig-4f449524-operator-quorum
format: 2
title: Axelar's gateway pays out locked tokens on keys a quantum computer could forge
status: confirmed
severity: HIGH
justification: "Forged operator keys pay out the gateway's tokens; any fix must pass on the same 32 operators' signatures."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26598000
contract:
  address: "0x4f4495243837681061c4743b74b3eedf548d56a5"
  name: "AxelarGatewayProxyMultisig"
  project: axelar
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4f4495243837681061c4743b74b3eedf548d56a5#code
  proxy_of: '0x16c22cbdd77350b1ac88adda344f691c12f41960'
  copies: 1
  family:
  upgradeable: 'yes'
  admin: '0x7acbae6cba67d78aaf69e47000884ae00f9b2525'
value:
  usd: 17281849
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move Axelar's Ethereum operators to post-quantum signatures and upgrade the gateway's auth module through governance.
evidence_level: source
checks:
- id: holds-zig
  call: "0xb2617246d0c6c0087f18703d576831899ca94f01"
  fn: "balanceOf(address)(uint256)"
  args: ["0x4f4495243837681061c4743b74b3eedf548d56a5"]
  is: "540871955713414189894074040"
  says: "the contract holds 540.9 million ZIG"
  for: [evidence-2, notes]
- id: sends-zig
  call: "0xb2617246d0c6c0087f18703d576831899ca94f01"
  data: "0xa9059cbb000000000000000000000000000000000000000000000000000000000a77acee000000000000000000000000000000000000000001bf66177896a01686c7feb8"
  from: "0x4f4495243837681061c4743b74b3eedf548d56a5"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the token lets the contract send all of its ZIG to anyone"
  for: [evidence-2, notes]
- id: holds-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x4f4495243837681061c4743b74b3eedf548d56a5"]
  is: "12805279596698"
  says: "the contract holds 12.8 million USDC"
  for: [evidence-2, notes]
- id: sends-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  data: "0xa9059cbb000000000000000000000000000000000000000000000000000000000a77acee00000000000000000000000000000000000000000000000000000ba57624409a"
  from: "0x4f4495243837681061c4743b74b3eedf548d56a5"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the token lets the contract send all of its USDC to anyone"
  for: [evidence-2, notes]
- id: impl
  call: '0x4f4495243837681061c4743b74b3eedf548d56a5'
  fn: implementation()(address)
  is: '0x16c22cbdd77350b1ac88adda344f691c12f41960'
  says: the proxy runs AxelarGateway at 0x16c22cbd
  for:
  - proxy_of
- id: auth
  call: '0x4f4495243837681061c4743b74b3eedf548d56a5'
  fn: authModule()(address)
  is: '0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0'
  says: the gateway checks command batches with the auth module at 0x3d3c73e9
  for:
  - what
  - evidence-1
- id: execute
  source: '0x16c22cbdd77350b1ac88adda344f691c12f41960'
  file: AxelarGateway.sol
  line: 519
  has: bool allowOperatorshipTransfer = IAxelarAuth(authModule).validateProof(messageHash, proof);
  says: execute runs a command batch only after the auth module accepts its proof
  for:
  - what
  - evidence-1
- id: weighted
  source: '0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0'
  file: contracts/auth/AxelarAuthWeighted.sol
  line: 105
  has: address signer = ECDSA.recover(messageHash, signatures[i]);
  says: the auth module recovers each operator signature with ECDSA and sums their weights
  for:
  - what
  - evidence-1
  - justification
- id: pay
  source: '0x16c22cbdd77350b1ac88adda344f691c12f41960'
  file: AxelarGateway.sol
  line: 747
  has: IERC20(tokenAddress).safeTransfer(account, amount);
  says: a mintToken command pays out a locked external token to any account
  for:
  - what
  - evidence-2
  - justification
  - whose
- id: governance
  call: '0x4f4495243837681061c4743b74b3eedf548d56a5'
  fn: governance()(address)
  is: '0x7acbae6cba67d78aaf69e47000884ae00f9b2525'
  says: the gateway's governance is AxelarServiceGovernance at 0x7acbae6c
  for:
  - admin
  - action
  - evidence-3
- id: upgrade
  source: '0x16c22cbdd77350b1ac88adda344f691c12f41960'
  file: AxelarGateway.sol
  lines:
  - 435
  - 439
  has: ') external override onlyGovernance {'
  says: only governance can upgrade the gateway
  for:
  - upgradeable
  - action
  - justification
  - evidence-3
- id: immutable
  source: '0x16c22cbdd77350b1ac88adda344f691c12f41960'
  file: AxelarGateway.sol
  line: 85
  has: address public immutable authModule;
  says: the auth module is fixed in the implementation, so changing it needs a new implementation
  for:
  - action
  - notes
- id: deploy
  ref: https://github.com/axelarnetwork/axelar-contract-deployments/blob/aabb4cec92b6a6af9acc2908191f99dfd6930c97/axelar-chains-config/info/mainnet.json
  says: Axelar's own deployment file lists this address as its Ethereum gateway and 0x7acbae6c as its service governance
  for:
  - project
- id: op-set
  logs: '0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0'
  topic: '0x05b53362d4afea7533e835bd99f6c0f2c251e2f08b5c461734829516519dd5ac'
  from: 26592246
  to: 26592246
  has: '0x00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000480000000000000000000000000000000000000000000000000000000000000e3550000000000000000000000000000000000000000000000000000000000000020'
  says: the operator set stored at block 26,592,246 has 32 members and a threshold of 58,197
  for:
  - justification
  - notes
- id: op-set-current
  logs: '0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0'
  topic: '0x05b53362d4afea7533e835bd99f6c0f2c251e2f08b5c461734829516519dd5ac'
  from: 26592247
  count: 0
  says: no other set was stored up to the finding's block, so those 32 operators sign the batches
  for:
  - justification
  - notes
- id: gw-governance
  call: '0x4f4495243837681061c4743b74b3eedf548d56a5'
  fn: governance()(address)
  is: '0x7acbae6cba67d78aaf69e47000884ae00f9b2525'
  says: only AxelarServiceGovernance can upgrade the gateway to another auth module
  for:
  - justification
  - action
  - notes
- id: gov-by-operators
  source: '0x7acbae6cba67d78aaf69e47000884ae00f9b2525'
  file: contracts/executable/AxelarExecutable.sol
  line: 46
  has: if (!gateway().validateContractCall(commandId, sourceChain, sourceAddress, payloadHash))
  says: a governance proposal reaches Ethereum only as a call the gateway approved, in a batch the operators signed
  for:
  - justification
  - notes
- id: gov-operator
  source: '0x7acbae6cba67d78aaf69e47000884ae00f9b2525'
  file: contracts/governance/AxelarServiceGovernance.sol
  lines:
  - 79
  - 82
  has: 'if (!operatorApprovals[proposalHash]) revert NotApproved();'
  says: the governance's own operator account runs only proposals approved that way
  for:
  - justification
  - notes
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: auth, execute and weighted show batches run on ECDSA operator signatures up to the threshold; pay shows mintToken pays locked tokens; governance and upgrade back the fix"
  claims: "7c806a4d859ada6093fe08bdc67cbc0e2d5b80427d7cd6a247dbdf6df1a2d8ce"
- who: "skylenet:T-01a260d3-894a-76fa-a9ed-77ecb5df83c6, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: execute checks operator ECDSA proofs through the auth module, mintToken pays locked tokens, and only governance upgrades the gateway; no other card covers this address."
  claims: "9634affdae8fa61fa2ddc8430e7dd2cc5cb5e01c2bccce7d3f0b1567a4bf092a"
- who: "siriusthemaster:reader-5584, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 13 checks re-ran ok at block 26,598,000 (1 written-record check skipped): execute pays out on the auth module's ECDSA operator quorum; only governance upgrades it, on calls the 32 operators approve."
  claims: "afb633d0f83622082f6fb0ebe92a71f23bcc0d1c05cb4051c6b0e8cbc8b4447a"
- who: "skylenet:T-01a2d0ac-c4d9-763e-8797-cb2b059ba4d8, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran: execute pays on the auth module's ECDSA operator quorum, only governance upgrades, and the gateway holds and can transfer 540.9M ZIG and 12.8M USDC."
  claims: "d6185fe5433c57a7085a33ad863a232cd8e48f44c88841a445542c1d4e5797ee"
related:
- axelarauthweighted-3d3c73e9-operator-quorum
---

## What happens

Axelar's Ethereum gateway holds tokens locked for the Axelar network and pays them out when a command batch carries ECDSA signatures from operators whose weight reaches the threshold. A quantum attacker who derives enough operator keys can sign a batch that pays out what it holds.

## Evidence

- [execute](https://etherscan.io/address/0x16c22cbdd77350b1ac88adda344f691c12f41960#code) runs a batch only after the [auth module](https://etherscan.io/address/0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0#code) recovers operator signatures with ECDSA up to the threshold.
- A [mintToken command](https://etherscan.io/address/0x16c22cbdd77350b1ac88adda344f691c12f41960#code) pays a locked token straight to the account the batch names. The gateway holds 540.9 million ZIG and 12.8 million USDC.
- Only [Axelar's service governance](https://etherscan.io/address/0x7acbae6cba67d78aaf69e47000884ae00f9b2525#code) can upgrade the gateway.

## Reviewer notes

### Mechanism

execute(input) decodes (data, proof), hashes data as an eth_sign message and calls authModule.validateProof, which recovers each signature with ECDSA, matches the signers against an operator set of the recent epochs and sums their weights up to the threshold. The batch's commands then run through onlySelf handlers: mintToken pays external tokens with safeTransfer (line 747) or mints gateway tokens, approveContractCall and approveContractCallWithMint approve deliveries to apps such as the Interchain Token Service, and transferOperatorship (current operators only) installs the next operator set. Upgrade is onlyGovernance; governance is AxelarServiceGovernance, which acts on proposals the Axelar network sends as approved contract calls through this gateway and on an operator multisig path. The auth module is immutable, so a post-quantum verifier arrives only through a governance upgrade.

### Checks

- eth_getCode at block 26,598,000: 1,205 bytes
- custom proxy: implementation() returns 0x16c22cbd; EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- owner() and admin() at block 26,598,000: no answer; governance() returns 0x7acbae6c, which upgrades the implementation
- Sourcify/Blockscout for 0x4f4495243837681061c4743b74b3eedf548d56a5: verified, name AxelarGatewayProxyMultisig
- value at block 26,598,000: 0.91 ETH + 23 priced tokens = $17,281,849
- Value: the header's $17,281,849 counts ETH and priced tokens; unpriced tokens are not counted.
- The auth module has its own cards (operator quorum and key rotation); this card covers what the gateway pays out on it. No card or review row on this address before.
- Not filed here: the Interchain Token Service 0xb5fb4be0 (no hit) releases through token managers on calls this gateway approves; its lock-and-unlock managers are leads.
- Rated HIGH: the only fix is an upgrade by Axelar's governance, whose proposals arrive in batches the forgeable operators sign. The set has 32 operators and at least 20 must sign, more than ten independent parties (the owner's census ruling, #5330, 2026-12-26).
- Not in `value.usd`, at DefiLlama's prices of block 26,738,500, which no check re-runs: ZIG $13.7M. So large a holding may not sell at that price.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26598000.
- 2026-12-10: checked at block 26,598,000 and moved to findings.
- 2026-12-26: MEDIUM to HIGH (step 2): the operators whose keys are forgeable are the only ones who can pass the fix, and they are 32.
- 2026-12-31: its largest holdings named (#209).
