---
id: litesig-4bc3c926-wallets-fixed-signers
format: 2
title: LiteSig 2-of-3 wallet locks its 13.19 ETH if two owners move to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless owners move their accounts to real code, and two owners can first move the
  ETH to a new wallet.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4bc3c92673d06688c865248c6696ea7c52d1710e'
  name: LiteSig
  code: verified
  code_url: https://etherscan.io/address/0x141a01b4ec8e9424dec5b866c0f580d552007ac5#code
  proxy_of: '0x141a01b4ec8e9424dec5b866c0f580d552007ac5'
  copies: 3947
  family: c0b0a4429eeb8cf6391515f545089810
value:
  usd: 23797
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Move this wallet's ETH to a new wallet before a second of its three owners moves its account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x141a01b4ec8e9424dec5b866c0f580d552007ac5'
  file: LiteSig.sol
  line: 139
  has: return ecrecover(hash, v, r, s);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: submit-loop
  source: '0x141a01b4ec8e9424dec5b866c0f580d552007ac5'
  file: LiteSig.sol
  lines:
  - 177
  - 187
  has: require(ownersMap[recovered], "Signature must be from an owner");
  says: each recovered address must be a distinct owner, in ascending order
  for:
  - evidence-1
  - justification
  - what
- id: submit-call
  source: '0x141a01b4ec8e9424dec5b866c0f580d552007ac5'
  file: LiteSig.sol
  lines:
  - 189
  - 191
  has: '(bool success, ) = address(destination).call{value: value}(data);'
  says: a signed submit can send any value to any address
  for:
  - action
  - justification
- id: init-once
  source: '0x141a01b4ec8e9424dec5b866c0f580d552007ac5'
  file: LiteSig.sol
  lines:
  - 63
  - 66
  has: require(!initialized, "Init function can only be run once");
  says: init runs only once
  for:
  - what
- id: init-set
  source: '0x141a01b4ec8e9424dec5b866c0f580d552007ac5'
  file: LiteSig.sol
  lines:
  - 85
  - 86
  has: owners = _owners;
  says: init sets the owners and the threshold
  for:
  - what
- id: logic-slot
  storage: '0x4bc3c92673d06688c865248c6696ea7c52d1710e'
  slot: '0xc5f16f0fcc639fa48a6947836d9850f504798523bf8c9a3a87d5876cf622bcf7'
  is: '0x000000000000000000000000141a01b4ec8e9424dec5b866c0f580d552007ac5'
  says: the proxy runs the LiteSig logic
  for:
  - what
- id: required
  call: '0x4bc3c92673d06688c865248c6696ea7c52d1710e'
  fn: requiredSignatures()(uint256)
  is: 2
  says: two signatures are required
  for:
  - action
  - evidence-1
  - what
- id: nonce
  call: '0x4bc3c92673d06688c865248c6696ea7c52d1710e'
  fn: nonce()(uint256)
  is: 0
  says: the wallet has never executed a transaction
  for:
  - what
- id: owner0
  call: '0x4bc3c92673d06688c865248c6696ea7c52d1710e'
  fn: owners(uint256)(address)
  args:
  - 0
  is: '0x75619a3bfa0ec8317b6862465df9ec49a7b197bb'
  says: first owner
  for:
  - action
  - evidence-2
  - what
  - whose
- id: owner1
  call: '0x4bc3c92673d06688c865248c6696ea7c52d1710e'
  fn: owners(uint256)(address)
  args:
  - 1
  is: '0xa1928477e339e985d3ec66fee94de7bdd2ac5650'
  says: second owner
  for:
  - action
  - evidence-2
  - what
  - whose
- id: owner2
  call: '0x4bc3c92673d06688c865248c6696ea7c52d1710e'
  fn: owners(uint256)(address)
  args:
  - 2
  is: '0xd007a6f8597c154912b18a397ea4ffbaa894112f'
  says: third owner
  for:
  - action
  - evidence-2
  - what
  - whose
- id: owner3
  call: '0x4bc3c92673d06688c865248c6696ea7c52d1710e'
  fn: owners(uint256)(address)
  args:
  - 3
  reverts: true
  says: there is no fourth owner
  for:
  - notes
- id: code0
  code: '0x75619a3bfa0ec8317b6862465df9ec49a7b197bb'
  is: empty
  says: the first owner has no code
  for:
  - evidence-2
  - whose
- id: code1
  code: '0xa1928477e339e985d3ec66fee94de7bdd2ac5650'
  is: empty
  says: the second owner has no code
  for:
  - evidence-2
  - whose
- id: code2
  code: '0xd007a6f8597c154912b18a397ea4ffbaa894112f'
  is: empty
  says: the third owner has no code
  for:
  - evidence-2
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4bc3c92673d06688c865248c6696ea7c52d1710e'
  is: 13187338080000000000
  says: the wallet holds 13.19 ETH
  for:
  - evidence-2
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-4bc3c926, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: LiteSig 2-of-3 wallet (13.19 ETH, 3,947 copies): owners fixed at creation, no ERC-1271, no upgrade;
    spends need two owners'' ECDSA signatures; it has never executed a transaction (nonce 0). Moved to wallets-fixed-signers,
    PQ-17, INFORMATIONAL (old HIGH): it locks if two owners move to real code. This card covers this address only.
    Refuter agreed with no objection.'
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This LiteSig wallet moves funds only with ECDSA signatures from two of its three owners, set once at creation; it has never executed a transaction. An owner whose account takes real code stops counting (an EIP-7702 delegation still counts), so two such owners lock its 13.19 ETH.

## Evidence

- [submit](https://etherscan.io/address/0x141a01b4ec8e9424dec5b866c0f580d552007ac5#code) recovers each signature with ecrecover and needs exactly two distinct owners, in ascending order.
- [The wallet](https://etherscan.io/address/0x4bc3c92673d06688c865248c6696ea7c52d1710e) holds 13.19 ETH and has three owners; none has code.

## Reviewer notes

### Mechanism

The address is a proxy that delegates to the logic address stored in a fixed slot; only its constructor writes that slot (Proxy.sol lines 9-17), and the LiteSig logic never writes it, so it cannot be upgraded. init (LiteSig.sol lines 63-96) sets owners, ownersMap and requiredSignatures and refuses a second call (line 65); no other function writes them. submit (149-199) needs exactly requiredSignatures signatures (2 at the block), recovers each with ecrecover (line 139, via safeRecover), requires each to be an owner in ascending order (184-185), then calls any destination with any value; a signed call to the wallet itself cannot re-run init. No function reads msg.sender for authorisation (tx.origin only enters the signed hash). Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so that owner can no longer sign; with two of three such owners nothing can leave.

### Checks

- Header facts: this address alone, at block 26,438,999; 3,947 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: submit and safeRecover have none (lines 119-199).
- Ruled out: a function that replaces owners or the threshold: only init writes them, and it runs once (line 65).
- Ruled out: an upgrade: the proxy slot is written only in the constructor (Proxy.sol lines 9-17) and holds the LiteSig logic at the block.
- Ruled out: an owner acting as caller: submit always needs the signatures; no function checks msg.sender.
- Ruled out: a fixed gas amount for ecrecover: the Solidity builtin forwards all gas (line 139).
- Ruled out: that this card speaks for the other 3,946 addresses running this proxy code: each has its own owners, threshold and balance.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
