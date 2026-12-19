---
id: contract-2b72b99b-signed-shortcut-lost
format: 2
title: Owner with real code can no longer sign NFT mint vouchers, still mints directly
status: candidate
severity: INFORMATIONAL
justification: Only the owner's signed vouchers stop; the owner still mints to the same buyer by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2b72b99b748cb220770bf471177ac60adfdb27b5'
  code: bytecode
  code_url: https://etherscan.io/address/0x2b72b99b748cb220770bf471177ac60adfdb27b5#code
  proxy_of: '0x58d1814c6b67118ea1c1756c2c881c4f250cf034'
  copies: 4
  family: dfe452ee6801989fb363d2818eed474d
  upgradeable: 'yes'
  admin: '0xc6c68d20d3252bd4dfca59202592db500e1da6e8'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: If the owner moves to real code, mint to buyers with the owner-only mint function instead of signed vouchers.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x2b72b99b748cb220770bf471177ac60adfdb27b5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x58d1814c6b67118ea1c1756c2c881c4f250cf034'
  says: the proxy runs the code at 0x58d1...f034
  for:
  - evidence-1
- id: redeem
  bytecode: '0x58d1814c6b67118ea1c1756c2c881c4f250cf034'
  has: 63c453dd08
  says: the code dispatches function 0xc453dd08, the mint that takes a voucher
  for:
  - what
- id: pay
  bytecode: '0x58d1814c6b67118ea1c1756c2c881c4f250cf034'
  has: 5b600034116115f857
  says: the voucher mint requires ETH sent with the call
  for:
  - what
  - whose
- id: cmp
  bytecode: '0x58d1814c6b67118ea1c1756c2c881c4f250cf034'
  has: 5b600061268f836130ab565b90508373ffffffffffffffffffffffffffffffffffffffff166126b282846130c5565b73ffffffffffffffffffffffffffffffffffffffff161461270857
  says: the verify routine requires the recovered address to equal the expected signer
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: owner-signer
  bytecode: '0x58d1814c6b67118ea1c1756c2c881c4f250cf034'
  has: 611662611657611286565b828460e0015161268456
  says: the mint passes owner() as the expected signer to the verify routine
  for:
  - evidence-1
  - justification
  - what
- id: owner-slot
  bytecode: '0x58d1814c6b67118ea1c1756c2c881c4f250cf034'
  has: 5b6000603360009054906101000a900473ffffffffffffffffffffffffffffffffffffffff169050
  says: owner() reads the address kept in storage slot 0x33
  for:
  - what
- id: sig-error
  bytecode: '0x58d1814c6b67118ea1c1756c2c881c4f250cf034'
  has: 52433a207369676e617475726520766572696669636174696f6e206572726f72
  says: 'the code holds the revert text ''RC: signature verification error'''
  for:
  - evidence-1
- id: no-1271
  bytecode: '0x58d1814c6b67118ea1c1756c2c881c4f250cf034'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x58d1814c6b67118ea1c1756c2c881c4f250cf034'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: rotate
  selector: '0x58d1814c6b67118ea1c1756c2c881c4f250cf034'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - notes
- id: rotate-gate
  bytecode: '0x58d1814c6b67118ea1c1756c2c881c4f250cf034'
  has: 5b611b3b611c97565b73ffffffffffffffffffffffffffffffffffffffff16611b59611286565b73ffffffffffffffffffffffffffffffffffffffff1614611baf57
  says: transferOwnership requires the caller to be owner()
  for:
  - notes
- id: owner
  call: '0x2b72b99b748cb220770bf471177ac60adfdb27b5'
  fn: owner()(address)
  is: '0xcb74867750e6a2de3fb99d024b21f55f825a727d'
  says: the owner at the block
  for:
  - action
- id: owner-eoa
  code: '0xcb74867750e6a2de3fb99d024b21f55f825a727d'
  is: empty
  says: the owner's account has no code, so it can still sign and call
  for:
  - notes
- id: direct-mint-dispatch
  bytecode: '0x58d1814c6b67118ea1c1756c2c881c4f250cf034'
  has: 5b3480156104e157600080fd5b506104fc60048036038101906104f79190613ebc565b6112b056
  says: the 0x942e5b87 entry rejects ETH, decodes its arguments (an address first) and jumps to its body at 0x12b0
  for:
  - what
- id: direct-mint-owner-gate
  bytecode: '0x58d1814c6b67118ea1c1756c2c881c4f250cf034'
  has: 5b6112b8611c97565b73ffffffffffffffffffffffffffffffffffffffff166112d6611286565b73ffffffffffffffffffffffffffffffffffffffff161461132c576040517f08c379a000000000000000000000000000000000000000000000000000000000815260040161132390614ce4565b60405180910390fd5b61133985858585856124f7565b
  says: 0x942e5b87's body requires msg.sender == owner() and then calls the mint core 0x24f7 with its arguments
  for:
  - action
  - justification
  - what
- id: voucher-same-core
  bytecode: '0x58d1814c6b67118ea1c1756c2c881c4f250cf034'
  has: 60015187608001516124f7565b
  says: the voucher path also calls the mint core 0x24f7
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
reviews:
- who: r-2b72b99b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: the owner keeps a direct mint (owner-only 0x942e5b87, the same mint core, any recipient),
    so the card is PQ-19: only the signed paid shortcut is lost, and the owner can still mint to the buyer directly
    (the card was edited after this answer)'
- who: reader-31, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: NFT proxy (implementation 0x58d1814c, unverified): the paid voucher mint accepts a voucher only
    when its ECDSA signature recovers owner(); no ERC-1271 path. Moved rotate-signer-before-migrating LOW -> signed-shortcut-lost
    INFORMATIONAL PQ-19: owner-only 0x942e5b87 checks msg.sender == owner(), takes a recipient and calls the same
    mint core (0x24f7) as the voucher path, so the owner keeps a direct mint to the same buyer. The owner is a plain
    account. 11 tokens minted, no pause switch, last paid mint at block 14,845,224. Holds about $0. Candidate on
    bytecode evidence. Reader correction from the refuter: pattern PQ-19, and the title, justification, what-2 and
    action rewritten.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: voucher mint 0xc453dd08 requires the signer to be owner() (owner-signer, cmp checks); owner-gated 0x942e5b87 calls the same mint core 0x24f7 (direct-mint-owner-gate)"
  claims: "31218c294a2143ea04d56f6f0aeafdaf6c780272569541805d7e4765cad08671"
related: []
---

## What happens

The paid mint function accepts a voucher only when its ECDSA signature recovers the contract's owner. If the owner's account takes real code, vouchers fail, but the owner can still mint to a buyer directly; an EIP-7702 delegation keeps working.

## Evidence

- The [code behind the proxy](https://etherscan.io/address/0x58d1814c6b67118ea1c1756c2c881c4f250cf034#code) compares the recovered address with owner() and reverts otherwise.

## Reviewer notes

### Mechanism

Proxy 0x2b72...27b5 (EIP-1967) runs unverified code 0x58d1...f034. Function 0xc453dd08 (body at pc 0x15b5) requires msg.value > 0 and a fee no larger than msg.value, hashes the voucher (EIP-712, domain name Rarecircles, version 1), then calls the verify routine at pc 0x2684 with the voucher's signature (offset 0xe0) and the result of the owner getter at pc 0x1286 (SLOAD slot 0x33). The verify routine recovers the signer with OpenZeppelin ECDSA (ecrecover STATICCALL at pc 0x3552) and requires recovered == expected, else 'RC: signature verification error'. transferOwnership (0xf2fde38b) and withdraw (0x2e1a7d4d) both require msgSender == owner(). The owner at the block is 0xcb74...727d, an account with no code (nonce 489); it is also the only address the study's table saw recovered here (16 calls, 2022). Pattern (reader, after the refuter): PQ-19, not PQ-17: owner-only 0x942e5b87 checks msg.sender == owner(), takes a recipient and calls the same mint core (0x24f7) the voucher path calls, so the key holder keeps a direct call for the same act for the same buyer.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: ERC-1271 for an owner with code: neither isValidSignature selector is in the code.
- Ruled out: Funds locked: withdraw sends the balance to the owner with a 2,300-gas transfer but needs no signature, and the contract holds about 0.00012 ETH (getEthBalance 120960000000000); new code at the owner that accepts such a transfer keeps it working, and ownership can move first.
- Ruled out: A direct owner mint without a voucher: of the owner-only functions found (transferOwnership, renounceOwnership, withdraw, 0x942e5b87, 0x30176e13, 0x162094c4), the only one that writes and logs, 0x942e5b87, emits ApprovalForAll, not Transfer; read from bytecode, not certain.
- Ruled out: Example recovery tx 0xedf24c...767e: its receipt shows it failed, so it is not cited.
- Ruled out: Three other addresses run the same code; this card covers this address only.
- Ruled out: A voucher already handed to a buyer and checked later: the owner can void every outstanding voucher without migrating by transferring ownership, since vouchers must recover the current owner; so this stays a notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
