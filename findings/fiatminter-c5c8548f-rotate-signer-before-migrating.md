---
id: fiatminter-c5c8548f-rotate-signer-before-migrating
format: 2
title: "A company signer must be replaced before its account takes real code"
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if a signer's account takes real code; each company's Safe names another signer by a direct call."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0xc5c8548f758e72160727775925653a2b25857b75"
  name: "FiatMinter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc5c8548f758e72160727775925653a2b25857b75#code
  proxy_of: "0xb3eddde1091a755e45e24b5debb0cb38fb70dcb1"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Have the company's Safe name another signer with grantCompanyRole before the signer's account takes real code."
evidence_level: source
checks:
- id: recover
  source: "0xb3eddde1091a755e45e24b5debb0cb38fb70dcb1"
  file: contracts/FiatMinter.sol
  line: 234
  has: ".recover(signature_)"
  says: "acceptMint recovers the signer of the order"
  for: [what, evidence-1, notes]
- id: match
  source: "0xb3eddde1091a755e45e24b5debb0cb38fb70dcb1"
  file: contracts/FiatMinter.sol
  line: 235
  has: "if (!hasRole(FIAT_MINTER_ROLE(companyId), verifiedAddress)) revert InvalidSignature();"
  says: "the signer must hold the company's signing role"
  for: [what, evidence-1, notes]
- id: accept
  call: "0xc5c8548f758e72160727775925653a2b25857b75"
  data: "0xbcb84eba000000000000000000000000e410303b0aa5380be6a8cb8bb9cc2afa1e19cb620000000000000000000000000000000000000000000000000000000000000898000000000000000000000000000000000000000000000000522810a26e500000be2910e6ce0a20bbc2766244b1d2ece211385d15ce3c3bb8a33b1af91d6e3c8f00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000419adfa25e08077e52d26667674a891c620a0738f689ad5a4aad11f01bd34ef22d70b00df5a4b6b76002cccfe6a432a7be20b52a0ea123918ec30e63985e9c67371c00000000000000000000000000000000000000000000000000000000000000"
  from: "0xfc6bd3d4ab4c986d46713d59f2688ad87bca61d8"
  at: 21142733
  is: "0x"
  says: "a real signed mint, replayed one block before it ran"
  for: [what, evidence-1, notes]
- id: accept-norole
  call: "0xc5c8548f758e72160727775925653a2b25857b75"
  data: "0xbcb84eba000000000000000000000000e410303b0aa5380be6a8cb8bb9cc2afa1e19cb620000000000000000000000000000000000000000000000000000000000000898000000000000000000000000000000000000000000000000522810a26e500000be2910e6ce0a20bbc2766244b1d2ece211385d15ce3c3bb8a33b1af91d6e3c8f00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000419adfa25e08077e52d26667674a891c620a0738f689ad5a4aad11f01bd34ef22d70b00df5a4b6b76002cccfe6a432a7be20b52a0ea123918ec30e63985e9c67371c00000000000000000000000000000000000000000000000000000000000000"
  from: "0xfc6bd3d4ab4c986d46713d59f2688ad87bca61d8"
  at: 21142733
  override:
    "0xc5c8548f758e72160727775925653a2b25857b75":
      stateDiff:
        "0x2933bab5a2a48c6886a5e33ac5d157004a8a90782189e607f68e9b27aa3b72dc": "0x0000000000000000000000000000000000000000000000000000000000000000"
  reverts: true
  says: "the same mint is refused once the signer's role is taken away"
  for: [what, evidence-1, justification, notes]
- id: accept-tx
  tx: "0x395184e6842b72c63aecb936467da413e8be84af4b1c090282f99c1d65bc0713"
  to: "0xc5c8548f758e72160727775925653a2b25857b75"
  ok: true
  says: "that mint succeeded"
  for: [evidence-1, notes]
- id: live
  call: "0xc5c8548f758e72160727775925653a2b25857b75"
  data: "0xbcb84eba000000000000000000000000e410303b0aa5380be6a8cb8bb9cc2afa1e19cb620000000000000000000000000000000000000000000000000000000000000b9e0000000000000000000000000000000000000000000000006f05b59d3b2000001709d9d2c96aaf7246f230f55b990267016de6035c10e0f615eb041007ea210100000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041b5321e8e922b2ce1bab8530ab96397ea4771bcdb74d7dd8348870fd909cd8a9271b3bc1696a12299ad7ad0b20c278b1eea6db7363dd98ef92bbbe3ed011862be1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0xfc6bd3d4ab4c986d46713d59f2688ad87bca61d8"
  override:
    "0xc5c8548f758e72160727775925653a2b25857b75":
      stateDiff:
        "0xea27c55acd1cd2ff526a2119bb04837470aa481c91efbf4bd8eb09d18ed42416": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x"
  says: "at the block a pending order can still be accepted, here with a test key given the role"
  for: [notes]
- id: live-norole
  call: "0xc5c8548f758e72160727775925653a2b25857b75"
  data: "0xbcb84eba000000000000000000000000e410303b0aa5380be6a8cb8bb9cc2afa1e19cb620000000000000000000000000000000000000000000000000000000000000b9e0000000000000000000000000000000000000000000000006f05b59d3b2000001709d9d2c96aaf7246f230f55b990267016de6035c10e0f615eb041007ea210100000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041b5321e8e922b2ce1bab8530ab96397ea4771bcdb74d7dd8348870fd909cd8a9271b3bc1696a12299ad7ad0b20c278b1eea6db7363dd98ef92bbbe3ed011862be1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0xfc6bd3d4ab4c986d46713d59f2688ad87bca61d8"
  reverts: true
  says: "and is refused while the test key has no role"
  for: [notes]
- id: key-1
  call: "0xc5c8548f758e72160727775925653a2b25857b75"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x2b9850760580c8d1a53a348f86929a9ee4cf5b78c1d49170dd2f08dc9642c879", "0xb685380a7aa29e41c34143549095c8e06a6f11c8"]
  is: true
  says: "a plain account signs for company 1"
  for: [what, justification, action, notes]
- id: key-1-code
  code: "0xb685380a7aa29e41c34143549095c8e06a6f11c8"
  is: empty
  says: "it has no code"
  for: [what, justification, action, notes]
- id: key-2
  call: "0xc5c8548f758e72160727775925653a2b25857b75"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x3c8b3cd28b48e02b5329c82aff07f1a3cffc3373f4901ea25d3aca5dcbdf8e00", "0x364910a56f87b03f6a8ce8ae3f4068ab2c6ec059"]
  is: true
  says: "another plain account signs for company 2"
  for: [what, justification, action, notes]
- id: key-2-code
  code: "0x364910a56f87b03f6a8ce8ae3f4068ab2c6ec059"
  is: empty
  says: "it has no code"
  for: [what, justification, action, notes]
- id: grant-line
  source: "0xb3eddde1091a755e45e24b5debb0cb38fb70dcb1"
  file: contracts/FiatMinter.sol
  line: 625
  has: "if (!hasRole(FIAT_MULTISIG_ROLE(companyId_), msg.sender)) revert RoleControl();"
  says: "grantCompanyRole asks only that the caller be the company's multisig"
  for: [what, evidence-2, justification, action, notes]
- id: grant-1
  call: "0xc5c8548f758e72160727775925653a2b25857b75"
  data: "0x11ed70310000000000000000000000000000000000000000000000000000000000000001000000000000000000000000bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb"
  from: "0x87b71dd17b960b0ff83260c79c08ec8bfe28f6b6"
  is: "0x"
  says: "company 1's Safe names another signer by a direct call"
  for: [what, evidence-2, justification, action, notes]
- id: grant-2
  call: "0xc5c8548f758e72160727775925653a2b25857b75"
  data: "0x11ed70310000000000000000000000000000000000000000000000000000000000000002000000000000000000000000bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb"
  from: "0x38cae5de4105b16cb3d3ac458f5d360e1481887d"
  is: "0x"
  says: "company 2's Safe does the same"
  for: [what, evidence-2, justification, action, notes]
- id: grant-other
  call: "0xc5c8548f758e72160727775925653a2b25857b75"
  data: "0x11ed70310000000000000000000000000000000000000000000000000000000000000001000000000000000000000000bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "any other account is refused"
  for: [evidence-2, notes]
- id: safe-1
  call: "0x87b71dd17b960b0ff83260c79c08ec8bfe28f6b6"
  fn: getThreshold()(uint256)
  is: "1"
  says: "one owner's approval is enough for company 1's Safe"
  for: [evidence-2, justification, action, notes]
- id: owners-1
  call: "0x87b71dd17b960b0ff83260c79c08ec8bfe28f6b6"
  fn: getOwners()(address[])
  is: ["0xb685380a7aa29e41c34143549095c8e06a6f11c8"]
  says: "the owners of company 1's Safe"
  for: [evidence-2, justification, notes]
- id: safe-2
  call: "0x38cae5de4105b16cb3d3ac458f5d360e1481887d"
  fn: getThreshold()(uint256)
  is: "1"
  says: "one owner's approval is enough for company 2's Safe"
  for: [evidence-2, justification, action, notes]
- id: owners-2
  call: "0x38cae5de4105b16cb3d3ac458f5d360e1481887d"
  fn: getOwners()(address[])
  is: ["0x364910a56f87b03f6a8ce8ae3f4068ab2c6ec059", "0xb48f44ec9845d77309213c37eeecd9e8525e0d84"]
  says: "the owners of company 2's Safe"
  for: [evidence-2, justification, notes]
- id: exec-1
  call: "0x87b71dd17b960b0ff83260c79c08ec8bfe28f6b6"
  data: "0x6a761202000000000000000000000000c5c8548f758e72160727775925653a2b25857b750000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000004411ed70310000000000000000000000000000000000000000000000000000000000000001000000000000000000000000bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000b685380a7aa29e41c34143549095c8e06a6f11c800000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000"
  from: "0xb685380a7aa29e41c34143549095c8e06a6f11c8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the owner runs that call through company 1's Safe by sending it, without a signature check"
  for: [justification, action, notes]
- id: exec-2
  call: "0x38cae5de4105b16cb3d3ac458f5d360e1481887d"
  data: "0x6a761202000000000000000000000000c5c8548f758e72160727775925653a2b25857b750000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000004411ed70310000000000000000000000000000000000000000000000000000000000000002000000000000000000000000bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000364910a56f87b03f6a8ce8ae3f4068ab2c6ec05900000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000"
  from: "0x364910a56f87b03f6a8ce8ae3f4068ab2c6ec059"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "and so does an owner of company 2's Safe"
  for: [justification, action, notes]
- id: role-admin
  call: "0xc5c8548f758e72160727775925653a2b25857b75"
  fn: getRoleAdmin(bytes32)(bytes32)
  args: ["0x2b9850760580c8d1a53a348f86929a9ee4cf5b78c1d49170dd2f08dc9642c879"]
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the zero role administers the signing roles"
  for: [notes]
- id: grantrole
  call: "0xc5c8548f758e72160727775925653a2b25857b75"
  data: "0x2f2ff15d2b9850760580c8d1a53a348f86929a9ee4cf5b78c1d49170dd2f08dc9642c879000000000000000000000000bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb"
  from: "0x87b71dd17b960b0ff83260c79c08ec8bfe28f6b6"
  reverts: true
  says: "the general grantRole refuses the company's Safe"
  for: [notes]
- id: logic
  storage: "0xc5c8548f758e72160727775925653a2b25857b75"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000b3eddde1091a755e45e24b5debb0cb38fb70dcb1"
  says: "the EIP-1967 implementation slot"
  for: [proxy_of, upgradeable, notes]
- id: upgrade
  source: "0xb3eddde1091a755e45e24b5debb0cb38fb70dcb1"
  file: contracts/FiatMinter.sol
  line: 882
  has: "if (msg.sender != _walletFactory.multisigAddress() && msg.sender != deployer)"
  says: "the platform's multisig and the deployer may upgrade the contract"
  for: [upgradeable, notes]
- id: two-companies
  call: "0xc5c8548f758e72160727775925653a2b25857b75"
  data: "0x2813d19d0000000000000000000000000000000000000000000000000000000000000003"
  is: "0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: "companies(3) is empty: the contract has no third company"
  for: [what]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: FiatMinter.sol:234-235 needs FIAT_MINTER_ROLE of the order's company; both companies' Safes (1-of-1, 1-of-2) replace a signer through grantCompanyRole (line 625), run by an owner's own call"
  claims: "cb7435379d717190d9a55b771dcb4e15bf3c0194b28c5b526051ddac5e8391ed"
related: []
---

## What happens

FiatMinter mints a stablecoin order only with an ECDSA signature of the company that took the payment. Each of its two companies signs with a plain account. If that account takes real code, its signatures are refused until the company's Safe names another signer by a direct call.

## Evidence

- A [real mint](https://etherscan.io/tx/0x395184e6842b72c63aecb936467da413e8be84af4b1c090282f99c1d65bc0713) passes with the company's signature and is refused once the signer's role is taken away.
- [grantCompanyRole](https://etherscan.io/address/0xc5c8548f758e72160727775925653a2b25857b75#code) names another signer; only the company's Safe can call it, and one owner is enough. The call passes for both companies.

## Reviewer notes

### Mechanism

A UUPS proxy of FiatMinter. acceptMint (lines 219 to 286) recovers the signer of the order's amounts, user and hash, and requires FIAT_MINTER_ROLE of the order's company; acceptBurn does the same. Company 1 has 0xb685380a and its Safe 0x87b71dd1 (1 of 1, owned by that key); company 2 has 0x364910a5 and its Safe 0x38cae5de (1 of 2, that key one of the owners). grantCompanyRole and revokeCompanyRole ask only that the caller hold the company's FIAT_MULTISIG_ROLE, which the Safe does. An owner with real code can still run its Safe by sending the transaction itself, which no signature check guards. So whoever loses replaces the key by a direct call, before or after, and the amended text covers the card (PQ-17).

The general grantRole is no way to replace a signer: the zero role administers the signing roles, no line of the contract grants it, and the call is refused.

The signed path is live: minting is switched on, one order of November 2024 is still pending, and it can be accepted at the block.

### Checks

- eth_getCode at block 26,732,540: 170 bytes
- EIP-1967 implementation slot at block 26,732,540: 0xb3eddde1091a755e45e24b5debb0cb38fb70dcb1
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,732,540: no answer
- the verified source of 0xb3eddde1091a755e45e24b5debb0cb38fb70dcb1 can upgrade: _authorizeUpgrade in FiatMinter does not always revert
- Sourcify for 0xc5c8548f758e72160727775925653a2b25857b75: verified, name ERC1967Proxy
- Sourcify for 0xb3eddde1091a755e45e24b5debb0cb38fb70dcb1: verified, name FiatMinter
- value at block 26,732,540: 0.00 ETH + 0 priced tokens = $0
- FiatMinter's two implementations, 0x896a4f34ec6e9486c153b8c9d05281f79e0bf8ec (until block 21,177,650) and 0xb3eddde1091a755e45e24b5debb0cb38fb70dcb1 (since), had an entry each. The companies and their signers exist only here, in the proxy's storage.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: filed for #6363, in place of the entries on its two implementations.
- 2026-12-29: confirmed; the count of companies checked, and "one plain account" made "a plain account", since the signing roles cannot be listed (#6363).
