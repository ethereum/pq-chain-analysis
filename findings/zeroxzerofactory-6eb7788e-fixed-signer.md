---
id: zeroxzerofactory-6eb7788e-fixed-signer
format: 2
title: NFTanya presale stops if its fixed ticket signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, presale buyers lose the presale mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6eb7788ee4f705951d3b990897c83190f9d790df'
  name: ZeroXZeroFactory
  code: verified
  code_url: https://etherscan.io/address/0x6eb7788ee4f705951d3b990897c83190f9d790df#code
  copies: 1
  admin: '0x7fc1ee08c2576ea242b6625011e6203e2d791f13'
value:
  usd: 476
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the ticket signer as a plain account, or turn the presale off and sell through buy, before moving it
  to real code.
evidence_level: source
checks:
- id: auth
  source: '0x6eb7788ee4f705951d3b990897c83190f9d790df'
  file: contracts/ZeroXZeroFactory.sol
  line: 151
  has: return _signerAddress == ethSignedHash.recover(signature);
  says: the ticket's ECDSA signer must equal signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: signer
  source: '0x6eb7788ee4f705951d3b990897c83190f9d790df'
  file: contracts/ZeroXZeroFactory.sol
  line: 23
  has: address public signerAddress = 0x82078e077526409D7057d533bD9eb722ea8Da2F2;
  says: the signer is set at declaration
  for:
  - action
  - evidence-1
  - justification
  - what
- id: noset
  call: '0x6eb7788ee4f705951d3b990897c83190f9d790df'
  fn: signerAddress()(address)
  is: '0x82078e077526409d7057d533bd9eb722ea8da2f2'
  says: the signer at the block is still the declared one
  for:
  - action
  - justification
  - what
- id: buy
  source: '0x6eb7788ee4f705951d3b990897c83190f9d790df'
  file: contracts/ZeroXZeroFactory.sol
  lines:
  - 154
  - 157
  has: require(msg.value == price * qty
  says: buy mints for payment with no signature
  for:
  - action
  - justification
  - what
- id: sale
  call: '0x6eb7788ee4f705951d3b990897c83190f9d790df'
  fn: saleActive()(bool)
  is: 'true'
  says: the public sale is open
  for:
  - justification
  - what
- id: prices
  call: '0x6eb7788ee4f705951d3b990897c83190f9d790df'
  fn: price()(uint256)
  is: '88000000000000000'
  says: the public price is 0.088 ETH, the same as presalePrice
  for:
  - what
- id: setpre
  source: '0x6eb7788ee4f705951d3b990897c83190f9d790df'
  file: contracts/ZeroXZeroFactory.sol
  line: 97
  has: function setPresaleActive(bool val) public onlyOwner
  says: the owner can turn the presale off
  for:
  - action
- id: withdraw
  source: '0x6eb7788ee4f705951d3b990897c83190f9d790df'
  file: contracts/ZeroXZeroFactory.sol
  lines:
  - 199
  - 200
  has: payable(_msgSender()).transfer(address(this).balance);
  says: the owner withdraws the sale proceeds
  for:
  - whose
- id: owner
  call: '0x6eb7788ee4f705951d3b990897c83190f9d790df'
  fn: owner()(address)
  is: '0x7fc1ee08c2576ea242b6625011e6203e2d791f13'
  says: the owner is set
  for:
  - whose
- id: "who-sends"
  source: "0x6eb7788ee4f705951d3b990897c83190f9d790df"
  file: "contracts/ZeroXZeroFactory.sol"
  line: 138
  has: "_create(_msgSender(), qty);"
  says: "presale acts for its sender: presale buyers send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: RefuterB37c, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0xZero factory: presale tickets need a fixed signerAddress (no setter, no ERC-1271); the public
    buy stays open at the same 0.088 ETH, and the owner can close the presale: liveness. Re-rated MEDIUM to INFORMATIONAL,
    PQ-17. Refuter agreed.'
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 10 checks re-ran ok; presale tickets are a refused act on a fixed signer (no setter); buy mints with no signature at the same price; the owner withdraws proceeds directly."
  claims: "95ddd684f69b687bcb0bb8dbd818581b3e64bd6e966d4b3b2cdfb19cf6fc8efc"
related: []
---

## What happens

The presale mints only with a ticket whose ECDSA signature recovers to a signer address set in the code, with no setter. If that signer's account takes real code, presale tickets fail. Presale buyers cannot make it vouch. The public sale, open at the same price, still mints.

## Evidence

- [isAuthorized](https://etherscan.io/address/0x6eb7788ee4f705951d3b990897c83190f9d790df#code) compares the recovered address with signerAddress, fixed at declaration.

## Reviewer notes

### Mechanism

presale (ZeroXZeroFactory.sol 117-141) requires isAuthorized (143-152): keccak(ticket, sender) as an eth-signed message, ECDSA recover, equal to signerAddress, declared at line 23 with no function that writes it. buy (154-162) mints the same supply at price with no signature; saleActive is true and price equals presalePrice (0.088 ETH) at the block. The owner (an EOA) can toggle presaleActive and saleActive and withdraw the sale proceeds held here. Nothing is locked if the signer migrates: only signed presale tickets stop. Amended text: presale buyers need the key's signature and lose the presale mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A setter for signerAddress: none in the source.
- Ruled out: Locked funds: the balance is sale proceeds the owner withdraws without any signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
