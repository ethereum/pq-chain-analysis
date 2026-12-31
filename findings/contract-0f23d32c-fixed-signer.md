---
id: contract-0f23d32c-fixed-signer
format: 2
title: "A bridge vault's tokens are stuck if this module's one validator takes real code"
status: confirmed
severity: CRITICAL
justification: "If its one validator takes real code, tokens in the vault relying on it are stuck: only that key can change the module."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0f23d32c4fd753cb652e5564051fbe94c434725b"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0f23d32c4fd753cb652e5564051fbe94c434725b#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: "Before the validator moves to real code, have it sign the vault's change to a module with other validators."
evidence_level: source
checks:
- id: path-route-ism
  call: "0xf993dba1d451716e5620a445c766d515eeecac3a"
  data: "0xde523cf3"
  is: "0x0000000000000000000000000f23d32c4fd753cb652e5564051fbe94c434725b"
  at: 26700000
  says: "the vault names this module"
  for: [evidence-3, what, justification]
- id: remote
  call: "0xf993dba1d451716e5620a445c766d515eeecac3a"
  fn: "governance()(address)"
  is: "0x185490a431b98215f2cc961b3d24c671805f152f"
  at: 26700000
  says: "the vault has a live governance account"
  for: [what, notes]
- id: rotate
  call: "0xf993dba1d451716e5620a445c766d515eeecac3a"
  data: "0x3bf2314000000000000000000000000000123b82b27c57d32e0bd19a6e8b528425f4ec5c00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x185490a431b98215f2cc961b3d24c671805f152f"
  reverts_with: "rotation not authorized"
  at: 26700000
  says: "the vault's governance cannot change the module without signatures of its present validators"
  for: [evidence-3, what, justification, action, notes]
- id: no-setter
  selector: "0xf993dba1d451716e5620a445c766d515eeecac3a"
  fn: "setInterchainSecurityModule(address)"
  absent: true
  at: 26700000
  says: "the vault has no plain setter for its module"
  for: [justification, notes]
- id: slot
  storage: "0xf993dba1d451716e5620a445c766d515eeecac3a"
  slot: "0x2"
  is: "0x0000000000000000000000000f23d32c4fd753cb652e5564051fbe94c434725b"
  at: 26700000
  says: "the module stands in slot 2, which only function 0x3bf23140 writes"
  for: [notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: vt
  call: "0x0f23d32c4fd753cb652e5564051fbe94c434725b"
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args: ["0x"]
  is: [["0xfe7e2f7b9347b2de58836b123de8308eb3cc71eb"], 1]
  says: the clone's fixed set is 1 validator with a threshold of 1
  for: [what, justification, evidence-2]
- id: clone
  bytecode: "0x0f23d32c4fd753cb652e5564051fbe94c434725b"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a14205af4"
  says: the runtime is a meta-proxy that delegatecalls this fixed implementation
  for: [what, evidence-1]
- id: noowner
  call: "0x0f23d32c4fd753cb652e5564051fbe94c434725b"
  fn: owner()(address)
  reverts: true
  says: the clone has no owner function
  for: [what, justification]
- id: args
  source: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  file: contracts/isms/multisig/StaticMultisigIsm.sol
  line: 25
  has: "return abi.decode(MetaProxy.metadata(), (address[], uint8));"
  says: validators and threshold come from the clone's own code, so they cannot be changed
  for: [what, justification, evidence-1, action]
- id: recover
  source: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  file: contracts/isms/multisig/AbstractMultisigIsm.sol
  lines: [86, 96]
  has: "address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));"
  says: verify recovers threshold ECDSA signatures and matches them to validators in order
  for: [what, justification, evidence-1]
- id: validator-1
  code: "0xfe7e2f7b9347b2de58836b123de8308eb3cc71eb"
  is: empty
  says: validator 1 has no code at the block
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: "anyone-delivers"
  source: "0x7b4d881c122a5e61adcffb56a2e3ce9927d53455"
  file: "Mailbox.sol"
  lines: [13115, 13119]
  has: "function process(bytes calldata _metadata, bytes calldata _message)"
  says: "any account can deliver a message through the Mailbox; no validator sends it"
  for:
  - what
  - justification
  - notes
- id: "amended"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 returns nothing for an account with real code unless that code vouches; an EIP-7702 delegation still recovers"
  for:
  - what
  - justification
- id: vault-not-a-proxy
  storage: "0xf993dba1d451716e5620a445c766d515eeecac3a"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  at: 26700000
  says: "the vault that relies on the module is not an EIP-1967 proxy"
  for: [what, justification, notes]
- id: vault-no-upgrade
  selector: "0xf993dba1d451716e5620a445c766d515eeecac3a"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the vault has no upgrade function"
  for: [what, justification, notes]
- id: vault-no-owner
  selector: "0xf993dba1d451716e5620a445c766d515eeecac3a"
  fn: "owner()"
  absent: true
  says: "nor an owner function"
  for: [what, justification, notes]
- id: vault-no-delegatecall
  bytecode: "0xf993dba1d451716e5620a445c766d515eeecac3a"
  has: "5af4"
  absent: true
  says: "the vault never hands a call over to other code, so nobody can change what it does"
  for: [what, justification, notes]
- id: vault-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args: ["0xf993dba1d451716e5620a445c766d515eeecac3a"]
  at: 26700000
  is: 0
  says: "the vault holds no USDT"
  for: [notes]
- id: vault-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0xf993dba1d451716e5620a445c766d515eeecac3a"]
  at: 26700000
  is: 0
  says: "the vault holds no USDC"
  for: [notes]
- id: vault-dai
  call: "0x6b175474e89094c44da98b954eedeac495271d0f"
  fn: balanceOf(address)(uint256)
  args: ["0xf993dba1d451716e5620a445c766d515eeecac3a"]
  at: 26700000
  is: 0
  says: "the vault holds no DAI"
  for: [notes]
- id: vault-weth
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: balanceOf(address)(uint256)
  args: ["0xf993dba1d451716e5620a445c766d515eeecac3a"]
  at: 26700000
  is: 0
  says: "the vault holds no WETH"
  for: [notes]
sources:
- who: "skylenet:T-01a26094-2b55-72d6-9ba9-a70cb9b2cd6b"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: "siriusthemaster:reader, Grok"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: vt is one validator with threshold 1, fixed in the clone. rotate reverts without that validator's signature, and the vault has no other module setter."
  claims: "cf92d581fb2f1c8eb5233c8819098f0010e09641e158d2b996f2dcd2afa703af"
---

## What happens

This Hyperlane module passes a message only when its one fixed validator signs. A bridge vault for USDT, USDC, DAI and WETH pays out only on its word. If that account takes real code, nothing leaves the vault, and only that validator's signature could have named another module.

## Evidence

- [verify](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers threshold ECDSA signatures and matches them to validators read from the clone's own code.
- [The clone](https://etherscan.io/address/0x0f23d32c4fd753cb652e5564051fbe94c434725b#readContract) lists its validators and threshold; it has no owner and no setter.
- [The vault](https://etherscan.io/address/0xf993dba1d451716e5620a445c766d515eeecac3a#code) names this module; its governance's call to name another is refused without the present validator's signature.

## Reviewer notes

### Mechanism

The clone is a meta-proxy of StaticMessageIdMultisigIsm 0x5371942d; validatorsAndThreshold decodes the validators and
threshold from the clone's own code, so they cannot change, and it has no owner. AbstractMultisigIsm.verify recovers
threshold signatures with ECDSA.recover and requires them in validator order; there is no ERC-1271 path. Under
EIP-8151 a validator with real code is not recovered, so once fewer than the threshold remain, nothing verifies. Amended text: any account can deliver a message through the Mailbox (Mailbox.sol line 13115), and a relayer does. The recipient loses the message, not the validator, and neither can run the validator's own code to vouch; no function replaces a validator: unfixed third-party (patterns.md PQ-17).

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 1 contract reaches this module, by design a token route: the vault 0xf993dba1 (unverified, read from its bytecode). Users deposit listed tokens for chain 766 and take them back on a message from there. The module stands in storage slot 2; the one function that writes it, 0x3bf23140, recovers signatures over the change and compares them with the present module's validators, else 'rotation not authorized'. The governance account 0x185490a4 can list tokens and set limits, but no function of the vault lets it name a module or move tokens. At that block the vault held no USDT, USDC, DAI or WETH. Nobody can switch its one reader once the validator is gone: CRITICAL (the census on #6070 and #6118).

### Checks

- Header facts at block 26,590,000; row 477 (#524), family `0xafbd2e31`; the six
  clones of that family each embed their own validator set, one card each. No validator has code.
- eth_getCode at block 26,590,000: 214 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x0f23d32c4fd753cb652e5564051fbe94c434725b: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified implementation, as the registry's card for the Base ISM 0x5bdfda33 (task #561).
- 2026-12-24: moved back from fixed/ with unfixed third-party: the recipient of a message cannot make a validator vouch, and no direct call replaces one (#4920).
- 2026-12-28: #6071: re-rated from INFORMATIONAL to CRITICAL by who can switch the contracts that rely on it (the census on #6118), and moved to triage/ as a candidate, without its old reviews.
- 2026-12-29: checks added for the ways to change the code and for who can act (#6034).
- 2026-12-29: vault balances checked (#6034).
