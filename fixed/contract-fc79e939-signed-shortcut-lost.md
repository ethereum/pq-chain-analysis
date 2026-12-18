---
id: contract-fc79e939-signed-shortcut-lost
format: 2
title: Signatures for this 1inch contract stop if its key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the one key moves to real code; that key can still make any call through the contract
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfc79e93958bd1c25a0ee7d3818fe72d33d529e35'
  code: bytecode
  code_url: https://etherscan.io/address/0xfc79e93958bd1c25a0ee7d3818fe72d33d529e35#code
  copies: 2
  family: 3aedfe0334c304d3038d1d56d343131a
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Act through direct calls from the key instead of signatures before moving the key's account to real code.
evidence_level: bytecode
checks:
- id: erc1271
  selector: '0xfc79e93958bd1c25a0ee7d3818fe72d33d529e35'
  fn: isValidSignature(bytes32,bytes)
  says: the contract answers the ERC-1271 selector 0x1626ba7e
  for:
  - what
- id: ecrecover
  bytecode: '0xfc79e93958bd1c25a0ee7d3818fe72d33d529e35'
  has: 60015afa
  says: 'the ecrecover precompile (address 1) is called with PUSH1 0x01, GAS, STATICCALL: all remaining gas, not
    a fixed amount'
  for:
  - evidence-1
  - justification
  - what
- id: key-const
  bytecode: '0xfc79e93958bd1c25a0ee7d3818fe72d33d529e35'
  has: 315b47a8c3780434b153667588db4ca628526e20
  says: the signing key's 20 bytes appear as a literal constant in the code
  for:
  - evidence-1
  - justification
  - what
- id: owner-gate
  bytecode: '0xfc79e93958bd1c25a0ee7d3818fe72d33d529e35'
  has: 315b47a8c3780434b153667588db4ca628526e20163303
  says: the key constant is XOR-compared against the caller (CALLER), gating an admin function on a direct call
    from that key
  for:
  - what
  - whose
- id: key-eoa
  code: '0x315b47a8c3780434b153667588db4ca628526e20'
  is: empty
  says: the key's account has no code at this block
  for:
  - what
- id: key-nonce
  nonce: '0x315b47a8c3780434b153667588db4ca628526e20'
  min: 21740
  says: 'the key is live: it has sent at least 21,740 transactions'
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfc79e93958bd1c25a0ee7d3818fe72d33d529e35'
  is: '0'
  says: the contract holds no ETH at this block
  for:
  - what
- id: owner-calls-any
  call: '0xfc79e93958bd1c25a0ee7d3818fe72d33d529e35'
  data: '0x3d006abd000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ca11bde05977b3631167028862be2a173976ca1100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000442cbb15c00000000000000000000000000000000000000000000000000000000'
  from: '0x315b47a8c3780434b153667588db4ca628526e20'
  is: 0x
  says: the key makes the contract call any target with any data (here Multicall3 getBlockNumber)
  for:
  - action
  - justification
  - what
- id: owner-call-executes
  call: '0xfc79e93958bd1c25a0ee7d3818fe72d33d529e35'
  data: '0x3d006abd000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ca11bde05977b3631167028862be2a173976ca11000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000004deadbeef00000000000000000000000000000000000000000000000000000000'
  from: '0x315b47a8c3780434b153667588db4ca628526e20'
  reverts: true
  says: 'the forwarded call is really executed: an unknown selector at the target reverts the whole call'
  for:
  - what
- id: others-refused
  call: '0xfc79e93958bd1c25a0ee7d3818fe72d33d529e35'
  data: '0x3d006abd000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ca11bde05977b3631167028862be2a173976ca1100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000442cbb15c00000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xc2aadfcc'
  says: any other caller is refused
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-fc79e939, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: the key can do the same act by a direct call through the owner-only arbitrary call forwarder
    0x3d006abd, so this is PQ-19 (signed shortcut lost), not PQ-17; action: no new deployment is needed; the key
    keeps acting directly and loses only ERC-1271 orders signed for this contract; what-3 understates the direct
    path: it is arbitrary calls, not only moving tokens and ETH out (the card was edited after this answer)'
- who: reader-24, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified 1inch contract: isValidSignature recovers with all gas and accepts only a key constant
    in the code (0x315b47a8, plain); no setter. The same key makes any call through the contract directly (0x3d006abd,
    refused for others), so a migrated key loses only signed orders: moved from signer-upgrade-only MEDIUM to signed-shortcut-lost,
    INFORMATIONAL PQ-19. The refuter''s objection (the author had PQ-17 and a redeploy action) is corrected; holds
    0 ETH. Stays a candidate (bytecode only).'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks show isValidSignature recovering to a code-constant EOA key (nonce 21740), which still calls any target directly while others are refused; nothing held."
  claims: "d493dd5a2c131d056ecf53795aa7a4186a9753586e3956037d7823259780233d"
related: []
---

## What happens

The contract accepts an ERC-1271 signature only when it recovers to one key fixed in its code. If that key moves to real code, its signatures stop counting; an EIP-7702 delegation keeps working. The key can still make any call through the contract directly; it holds nothing now.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0xfc79e93958bd1c25a0ee7d3818fe72d33d529e35#code) recovers the signer with ecrecover and compares it with a key written into the code.

## Reviewer notes

### Mechanism

isValidSignature (selector 0x1626ba7e, the ERC-1271 signature) rejects anything but a 65-byte signature, then calls the ecrecover precompile with all remaining gas (bytes 60015afa: PUSH1 0x01, GAS, STATICCALL) and returns the magic value only if the recovered address equals a 20-byte constant written into the code. The same constant gates several other functions as the direct caller (XOR against CALLER, bytes ...163303 right after the constant): an ETH sweep, a WETH unwrap, and ERC-20 transfer/approve calls. No function in the 19,130-byte runtime writes a new value over that constant, there is no DELEGATECALL and no upgrade selector, and the scaffold found no proxy slot, so the key cannot be replaced except by a new deployment.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a proxy or upgrade path: the scaffold found no proxy slot and no DELEGATECALL; code is 19,130 bytes with no setter for the key, so this is a fixed signer, not upgrade-only.
- Ruled out: an ERC-1271 path for a key with code: the comparison is on the ecrecover result alone, not on calling back the recovered address.
- Ruled out: a gas fault: the recovery is given all remaining gas (GAS before STATICCALL), not a constant below 6,100.
- Ruled out: key unset or already a contract: the key has no code and has sent at least 21,740 transactions, so it is live.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
