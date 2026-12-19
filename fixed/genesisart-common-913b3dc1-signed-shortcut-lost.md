---
id: genesisart-common-913b3dc1-signed-shortcut-lost
format: 2
title: GenesisArt sale orders signed by accounts with real code stop being accepted
status: confirmed
severity: INFORMATIONAL
justification: Only a signer that moves its account to real code loses signed orders; it can still trade by calling
  the sale itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x913b3dc1eff8d3e322c926a5b6888bc9fd68ff99'
  name: GenesisArt_Common
  code: verified
  code_url: https://etherscan.io/address/0x913b3dc1eff8d3e322c926a5b6888bc9fd68ff99#code
  copies: 2
  family: 70f1f99cb5f995fe5812242897de975a
  upgradeable: 'no'
  admin: '0x2cb8520c20c5694f0ebddc908796545faa57e605'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell traders whose accounts will take real code to trade by calling the sale themselves, against the other
  party's signed order.
evidence_level: source
checks:
- id: recover
  source: '0x913b3dc1eff8d3e322c926a5b6888bc9fd68ff99'
  file: GenesisArt_Common.sol
  line: 1374
  has: 'require(ECDSA.recover(digest, sig) == data.from, "GenesisArt: signature mismatch");'
  says: an order counts only if its ECDSA signer is the order's party
  for:
  - evidence-1
  - justification
  - what
- id: sell-call
  source: '0x913b3dc1eff8d3e322c926a5b6888bc9fd68ff99'
  file: GenesisArt_Common.sol
  line: 1440
  has: 'require(msg.sender == data.to, "GenesisArt: not allowed to sell");'
  says: in tokenSaleFrom the buyer signs and the seller calls
  for:
  - action
  - evidence-2
  - justification
  - what
- id: buy-call
  source: '0x913b3dc1eff8d3e322c926a5b6888bc9fd68ff99'
  file: GenesisArt_Common.sol
  line: 1508
  has: 'require(msg.sender == data.to, "GenesisArt: not allowed to buy");'
  says: in tokenSale the seller signs and the buyer calls
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sig-move
  source: '0x913b3dc1eff8d3e322c926a5b6888bc9fd68ff99'
  file: GenesisArt_Common.sol
  line: 1527
  has: _safeTransferWithSig(data.from, data.to, data.id, data.amount, transferData);
  says: a seller's signed order moves the seller's NFT to the buyer
  for:
  - what
  - whose
- id: buyer-pay
  source: '0x913b3dc1eff8d3e322c926a5b6888bc9fd68ff99'
  file: GenesisArt_Common.sol
  line: 1446
  has: tradingToken.safeTransferFrom(data.from, address(this), data.value);
  says: a buyer's signed order pulls the price from the buyer's tokens
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-913b3dc1, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GenesisArt''s sale orders accept only an ECDSA signature from the signing party; a party with
    real code can still trade by calling tokenSale against the other''s signed order: INFORMATIONAL under PQ-19
    (was LOW). Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifySig (GenesisArt_Common.sol:1371-1375) is ECDSA-only with no ERC-1271; tokenSale/tokenSaleFrom (1508/1440) let the non-signing party call, so a migrated signer can still trade"
  claims: "eee4c5d19f4fb3ef42e97784d8c7461bee813d1895fb9d7418700e7184386ea5"
related: []
---

## What happens

GenesisArt_Common sells its NFTs for ERC-20 tokens: one party signs an order with ECDSA, the other calls the sale. An order signed by an account with real code stops counting; an EIP-7702 delegation keeps working, and that account can still trade by calling the sale itself.

## Evidence

- [_verifySig](https://etherscan.io/address/0x913b3dc1eff8d3e322c926a5b6888bc9fd68ff99#code) accepts an order only if the ECDSA signer is the order's party; there is no ERC-1271 path.
- [tokenSale and tokenSaleFrom](https://etherscan.io/address/0x913b3dc1eff8d3e322c926a5b6888bc9fd68ff99#code) are called by the party that did not sign: the buyer in one, the seller in the other.

## Reviewer notes

### Mechanism

tokenSale (seller signs): builds ForwardData with from = seller, to = buyer, checks the buyer's nonce, _verifySig requires ECDSA.recover(EIP-712 digest, sig) == seller (line 1374), requires msg.sender == buyer (line 1508), pulls the price from the buyer (line 1514), pays fees and the seller, and moves the NFT from the seller with _safeTransferWithSig, which needs no approval (lines 1081-1103, 1527/1543). tokenSaleFrom (buyer signs): swaps the roles (lines 1428-1429), so the recovered address must be the buyer, msg.sender must be the seller (line 1440), the price is pulled from the buyer (line 1446) and the NFT moves with safeTransferFrom from the caller (lines 1459/1475). A seller whose account has real code can still sell by calling tokenSaleFrom against a buyer's signed order; a buyer with real code can still buy by calling tokenSale against a seller's order; plain ERC-1155 transfers need no signature. No signature is checked after the other party has acted: each order is checked in the call that fills it. Under EIP-8151 an order signed by an account with real code recovers nothing and the sale reverts with 'signature mismatch'.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: _verifySig (lines 1371-1375) only compares the ECDSA result with the party.
- Ruled out: a signature relied on before it is checked: each order is recovered in the same call that fills it, so this is not a rechecked signature.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all gas (line 556).
- Ruled out: a proxy or upgrade: the tool read no proxy and no DELEGATECALL; the owner, 0x2cb8520c20c5694f0ebddc908796545faa57e605, can only mint, burn and set the URI.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
