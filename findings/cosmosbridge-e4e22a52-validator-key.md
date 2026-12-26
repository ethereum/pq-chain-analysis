---
id: cosmosbridge-e4e22a52-validator-key
format: 2
title: Cosmos bridge pays USDC on one whitelist validator's ECDSA signature
status: confirmed
severity: MEDIUM
justification: "Forging a validator key drains the USDC; the owner can point the bridge at a post-quantum vault that pays users out."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xe4e22a524f2b104cb71fb154f72736bd02722ff4"
  name: "CosmosBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe4e22a524f2b104cb71fb154f72736bd02722ff4#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x046948af48678ab4ab478a3732ca6ab21b13513a"
value:
  usd: 839
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the bridge at a vault that checks post-quantum signatures and approves a one-time signer for each withdrawal."
evidence_level: source
checks:
- id: recover
  source: '0xe4e22a524f2b104cb71fb154f72736bd02722ff4'
  file: contracts/CosmosBridge.sol
  line: 90
  has: address signer = recoverSignerAddress(getEthSignedMessageHash(messageHash), signature);
  says: withdraw recovers the signer of the withdrawal message
  for:
  - what
  - evidence-1
  - justification
- id: ecr
  source: '0xe4e22a524f2b104cb71fb154f72736bd02722ff4'
  file: contracts/CosmosBridge.sol
  line: 157
  has: return ecrecover(messageHash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - what
  - evidence-1
- id: isval
  source: '0xe4e22a524f2b104cb71fb154f72736bd02722ff4'
  file: contracts/CosmosBridge.sol
  line: 92
  has: 'require(IValidator(vault).isValidator(signer), "withdraw: invalid signature");'
  says: the recovered address must be a validator of the whitelist contract
  for:
  - what
  - evidence-1
- id: pay
  source: '0xe4e22a524f2b104cb71fb154f72736bd02722ff4'
  file: contracts/CosmosBridge.sol
  line: 97
  has: IERC20(underlying).transfer(receiver, amount);
  says: a valid withdrawal transfers the underlying token to the receiver
  for:
  - what
  - evidence-2
- id: deposit
  source: '0xe4e22a524f2b104cb71fb154f72736bd02722ff4'
  file: contracts/CosmosBridge.sol
  line: 71
  has: IERC20(token).transferFrom(from, _self, amount);
  says: any caller deposits its own tokens into the bridge
  for:
  - whose
  - what
- id: vault
  call: '0xe4e22a524f2b104cb71fb154f72736bd02722ff4'
  fn: vault()(address)
  is: '0x1b0adaf78383a55ef8444caf9b27adb57b4d8402'
  says: the whitelist contract the bridge asks
  for:
  - what
  - notes
- id: usdc
  call: '0xe4e22a524f2b104cb71fb154f72736bd02722ff4'
  fn: underlying()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the bridged token is USDC
  for:
  - what
  - evidence-3
- id: setval
  source: '0x1b0adaf78383a55ef8444caf9b27adb57b4d8402'
  file: contracts/WhiteListVault.sol
  lines:
  - 21
  - 29
  has: function setValidator(address account) external onlyOwner {
  says: the whitelist's owner adds or removes a validator
  for:
  - justification
  - notes
- id: count
  call: '0x1b0adaf78383a55ef8444caf9b27adb57b4d8402'
  fn: validatorCount()(uint256)
  is: '5'
  says: the whitelist counts 5 validators
  for:
  - what
  - justification
- id: tdep
  call: '0xe4e22a524f2b104cb71fb154f72736bd02722ff4'
  fn: totalDeposits()(uint256)
  is: 839406359
  says: the bridge records 839.41 USDC of user deposits
  for:
  - whose
  - what
  - notes
- id: bal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe4e22a524f2b104cb71fb154f72736bd02722ff4'
  is: 839406359
  says: the bridge holds exactly its recorded deposits in USDC
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: no-proxy
  storage: '0xe4e22a524f2b104cb71fb154f72736bd02722ff4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - justification
  - action
- id: no-upgrade
  selector: '0xe4e22a524f2b104cb71fb154f72736bd02722ff4'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - justification
  - action
- id: one-time-run
  ref: 'https://github.com/skylenet/pq-chain-analysis/blob/c9355e577f7ecbfea4c6557547050b7836046306/runs/5330-one-time-signer/output.txt'
  says: 'a fork run at the block: test_cosmosbridge_e4e22a52 passes; the post-quantum batch pays the pool out and the other signatures are refused'
  for: [justification, action, notes]
sources:
- who: "skylenet:T-01a261e8-8d20-7160-bd8c-beb54c5406ad, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a2617d-053f-7132-a702-957a7ced904a, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw recovers one signature and requires a validator of the deployed WhiteListVault, whose owner sets validators; pays USDC; no proxy or upgrade"
  claims: "88a8ae13137cdefa769c3df216bc85a09225fa0c3582dfd7d7a1c81ebc70f70a"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw takes one validator's ECDSA signature (92) and setVault is the owner's (42); my own fork run paid out by a vault with a hash-based signature check, so MEDIUM holds."
  claims: "870416cb120b01438d3ac061d361a37274661d894a78edc46db427209c26d261"
related: []
---

## What happens

The bridge holds its users' USDC deposits, 839.41 at the block. withdraw pays any receiver any amount once one of the whitelist's five validators signs the withdrawal message with ECDSA. Forging one validator key drains the bridge.

## Evidence

- [withdraw](https://etherscan.io/address/0xe4e22a524f2b104cb71fb154f72736bd02722ff4#code) recovers the signature with ecrecover and requires it to be a validator of the whitelist contract.
- A valid withdrawal [transfers](https://etherscan.io/address/0xe4e22a524f2b104cb71fb154f72736bd02722ff4#code) the USDC to the receiver the message names.
- The bridge holds 839.41 [USDC](https://etherscan.io/token/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48) at the block, exactly its recorded deposits.

## Reviewer notes

### Mechanism

deposit (CosmosBridge.sol 71) pulls the depositor's tokens in. withdraw (85-100) hashes receiver, amount and nonce, recovers the signer with ecrecover (138-158) and requires IValidator(vault).isValidator(signer) (92), then transfers the USDC (97). One signature from one of the whitelist's five validators (validatorCount 5) is enough. setValidator on the whitelist is onlyOwner (21-29) and installs other ECDSA keys. At block 26,600,000 the bridge holds 839.41 USDC, exactly its recorded user deposits. The code is immutable: no proxy, no upgrade selector. Rated MEDIUM (exposure rubric, step 3; the one-time-signer route, the owner, 2026-12-26): the owner can hand its ownership and the vault, through setVault and transferOwnership, to a new vault that checks a post-quantum signature and, inside one payout, installs an address recovered from a made-up signature, then removes it. A fork run at the block shows it: all 839.41 USDC are paid out, while an ordinary ECDSA key's signature, a batch with the receiver changed and the made-up signature sent straight to the bridge are refused.

### Checks

- eth_getCode at block 26,600,000: 10,283 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0x046948af48678ab4ab478a3732ca6ab21b13513a
- Sourcify/Blockscout for 0xe4e22a524f2b104cb71fb154f72736bd02722ff4: verified, name CosmosBridge
- value at block 26,600,000: 0.00 ETH + 1 priced token = $839
- Holds 839.41 USDC at block 26,600,000, exactly its recorded deposits.
- setValidator installs other ECDSA keys; setVault can point the bridge at a vault that approves a one-time signer only inside a post-quantum-checked withdrawal (the fork run).
- Project left empty: no check names the team.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: checked for #1638 against verified source; backed immutability with checks and tied the evidence and action to their checks.
- 2026-12-26: #5330: MEDIUM kept by the one-time-signer route (the owner, 2026-12-26), no longer on a validator signing the USDC out; a fork run at the block backs it.
