---
id: contract-a56e1a37-fixed-signer
format: 2
title: "Coins bridged here are lost if two of four validators take real code"
status: candidate
severity: CRITICAL
justification: "If two of four validators take real code, coins sent here are lost; nobody can switch the module for 11 of 16 contracts."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xa56e1a374bfe91885c53702d2f51ddba95f0ec5a"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa56e1a374bfe91885c53702d2f51ddba95f0ec5a#code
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
impact: funds-loss
unfixed: third-party
action: "Before validators move to real code, warn holders to bring their coins home and stop sending them."
evidence_level: source
checks:
- id: path-route-ism
  call: "0x4ec37b685e812fc7732554587d68564b0ab34698"
  data: "0xde523cf3"
  is: "0x000000000000000000000000bba8ce5ae24d173135955890817c384dcb9ed5e0"
  at: 26700000
  says: "the coin names this module, which its deployer holds"
  for: [evidence-3, what, justification]
- id: path-step-1
  call: "0xbba8ce5ae24d173135955890817c384dcb9ed5e0"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000012370101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000004ec37b685e812fc7732554587d68564b0ab346980000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000"
  is: "0x0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  at: 26700000
  says: "for a message from Robinhood Chain, 0xbba8ce5a asks 0x9890de74"
  for: [evidence-3, what, justification]
- id: path-step-2
  call: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000012370101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000004ec37b685e812fc7732554587d68564b0ab346980000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  at: 26700000
  says: "for a message from Robinhood Chain, 0x9890de74 lists 0x5777ee08 among its modules"
  for: [evidence-3, what, justification]
- id: path-step-3
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000012370101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000004ec37b685e812fc7732554587d68564b0ab346980000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000"
  is: "0x00000000000000000000000085769885e029a990fd682573fc1e5f97621ea0d4"
  at: 26700000
  says: "for a message from Robinhood Chain, 0x5777ee08 asks 0x85769885"
  for: [evidence-3, what, justification]
- id: path-step-4
  call: "0x85769885e029a990fd682573fc1e5f97621ea0d4"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000012370101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000004ec37b685e812fc7732554587d68564b0ab346980000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000080406aac6283b86e441007d58a472ebbf813a8a3000000000000000000000000a56e1a374bfe91885c53702d2f51ddba95f0ec5a"
  at: 26700000
  says: "for a message from Robinhood Chain, 0x85769885 lists 0xa56e1a37 among its modules"
  for: [evidence-3, what, justification]
- id: module-fixed
  call: "0x72b3288863ba7d39b329667baa4878a19d4db9f7"
  data: "0x2e779beb000000000000000000000000a56e1a374bfe91885c53702d2f51ddba95f0ec5a"
  from: "0xc9227e195cfa9a474108f37053d3015e3039d68c"
  reverts_with: "0x682a9065"
  at: 26700000
  says: "the deployer refuses a new module even from the one account that could set it"
  for: [evidence-3, what, justification, action, notes]
- id: coin-no-owner
  call: "0x4ec37b685e812fc7732554587d68564b0ab34698"
  fn: "owner()(address)"
  is: "0x0000000000000000000000000000000000000000"
  at: 26700000
  says: "the coin has no owner"
  for: [what, justification, notes]
- id: coin-supply
  call: "0x4ec37b685e812fc7732554587d68564b0ab34698"
  fn: "totalSupply()(uint256)"
  is: "1000000000000000000000000000"
  at: 26700000
  says: "the coin is live: a billion exist on Ethereum"
  for: [what, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/a67f8e7e9fe4d2137fdafcc2107bef9df7baf31f/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: vt
  call: "0xa56e1a374bfe91885c53702d2f51ddba95f0ec5a"
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args: ["0x"]
  is: [["0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0xa2adc5fb1ecdbb65a4ffdc92a6fb6210a5181eee", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xc9ec22da8648563a42882dfe3dcfc004e2d1e842"], 3]
  says: the clone's fixed set is 4 validators with a threshold of 3
  for: [what, justification, evidence-2]
- id: clone
  bytecode: "0xa56e1a374bfe91885c53702d2f51ddba95f0ec5a"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a14205af4"
  says: the runtime is a meta-proxy that delegatecalls this fixed implementation
  for: [what, evidence-1]
- id: noowner
  call: "0xa56e1a374bfe91885c53702d2f51ddba95f0ec5a"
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
  code: "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36"
  is: empty
  says: validator 1 has no code at the block
  for: [notes]
- id: validator-2
  code: "0xa2adc5fb1ecdbb65a4ffdc92a6fb6210a5181eee"
  is: empty
  says: validator 2 has no code at the block
  for: [notes]
- id: validator-3
  code: "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  is: empty
  says: validator 3 has no code at the block
  for: [notes]
- id: validator-4
  code: "0xc9ec22da8648563a42882dfe3dcfc004e2d1e842"
  is: empty
  says: validator 4 has no code at the block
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
---

## What happens

This Hyperlane module passes messages from Robinhood Chain only when three of its four fixed validators sign. 16 contracts that pay out tokens rely on it, and nobody can switch it for 11. If two take real code, coins sent here are burnt there and never minted. Users can't make one vouch.

## Evidence

- [verify](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers threshold ECDSA signatures and matches them to validators read from the clone's own code.
- [The clone](https://etherscan.io/address/0xa56e1a374bfe91885c53702d2f51ddba95f0ec5a#readContract) lists its validators and threshold; it has no owner and no setter.
- [A coin that relies on it](https://etherscan.io/address/0x4ec37b685e812fc7732554587d68564b0ab34698#code) reads its module from a deployer that can set it only once; the coin has no owner.

## Reviewer notes

### Mechanism

The clone is a meta-proxy of StaticMessageIdMultisigIsm 0x5371942d; validatorsAndThreshold decodes the validators and
threshold from the clone's own code, so they cannot change, and it has no owner. AbstractMultisigIsm.verify recovers
threshold signatures with ECDSA.recover and requires them in validator order; there is no ERC-1271 path. Under
EIP-8151 a validator with real code is not recovered, so once fewer than the threshold remain, nothing verifies. Amended text: any account can deliver a message through the Mailbox (Mailbox.sol line 13115), and a relayer does. The recipient loses the message, not the validator, and neither can run the validator's own code to vouch; no function replaces a validator: unfixed third-party (patterns.md PQ-17).

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 20 reach this module. 16 pay out tokens and can't pass a message once these validators are gone. Nobody can change the module for 11: 0x10926daa, 0x2446b94d, 0x2d563ac4, 0x35669c24, 0x43461e17, 0x4ec37b68, 0x562569b7, 0x5a83ee23, 0x6f83ad17, 0x9df99d25, 0xb364b9a9. They are coins of one launchpad: sending one burns it on its chain and mints it here, and their deployer 0x72b32888 fixed the module at launch. 5 have an account that can: 0x07c747b0, 0xb76eaa8b, 0xc7e0ace8, 0x501b17e5, 0xb66d56a6. The other 3 hold no tokens. Hyperlane's own default routing sits on the coins' path from this chain; its owner could name other validators there, but it is no party to these coins. No bridge transfer to or from Ethereum was on record for them at the block; that doesn't set the rating. Rated CRITICAL by most of them (the census on #6070 and #6098): people who send coins would lose them, and no update path exists.

### Checks

  clones of that family each embed their own validator set, one card each. No validator has code at the block.
- Not established: which Mailbox route or recipient uses this ISM; the card does not depend on it.
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0xa56e1a374bfe91885c53702d2f51ddba95f0ec5a: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified implementation, as the registry's card for the Base ISM 0x5bdfda33 (task #561).
- 2026-12-24: moved back from fixed/ with unfixed third-party: the recipient of a message cannot make a validator vouch, and no direct call replaces one (#4920).
- 2026-12-28: #6071: re-rated from INFORMATIONAL to CRITICAL by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
