---
id: localethereumescrows-867ffb5a-signed-shortcut-lost
format: 2
title: Escrow parties lose relayed instructions if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A party that moves its account to real code loses the signed instructions; each has a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x867ffb5a3871b500f65bdfafe0136f9667deae06'
  name: LocalEthereumEscrows
  project: localethereum
  label: LocalEthereum 1
  code: verified
  code_url: https://etherscan.io/address/0x867ffb5a3871b500f65bdfafe0136f9667deae06#code
  copies: 2
  family: 583c5a3723df423540d14111dee85852
  upgradeable: 'no'
  admin: '0x47d70d729c6efd464cc49ebb6f4ee240219ecb9e'
value:
  usd: 11923
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell buyers and sellers to send release and cancel instructions by direct call once their account takes
  real code.
evidence_level: source
checks:
- id: batch-public
  source: '0x867ffb5a3871b500f65bdfafe0136f9667deae06'
  file: LocalEthereumEscrows.sol
  has: ) public returns (bool[]) {
  says: batchRelay has no caller restriction, so anyone can submit the signed instructions
  line: 299
  for:
  - what
- id: relay-recover
  source: '0x867ffb5a3871b500f65bdfafe0136f9667deae06'
  file: LocalEthereumEscrows.sol
  has: return recoverAddress(_hash, _v, _r, _s);
  says: a signed instruction's signer is recovered with recoverAddress
  line: 675
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x867ffb5a3871b500f65bdfafe0136f9667deae06'
  file: LocalEthereumEscrows.sol
  has: return ecrecover(_prefixedHash, _v, _r, _s);
  says: recoverAddress is a plain ecrecover, with no ERC-1271 fallback and no gas amount
  line: 717
  for:
  - evidence-1
  - justification
  - what
- id: relay-buyer
  source: '0x867ffb5a3871b500f65bdfafe0136f9667deae06'
  file: LocalEthereumEscrows.sol
  has: if (_relayedSender == _buyer) {
  says: the recovered signer must equal the trade's buyer for the buyer's instructions
  line: 427
  for:
  - evidence-1
  - what
- id: relay-seller
  source: '0x867ffb5a3871b500f65bdfafe0136f9667deae06'
  file: LocalEthereumEscrows.sol
  has: '} else if (_relayedSender == _seller) {'
  says: the recovered signer must equal the trade's seller for the seller's instructions
  line: 436
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x867ffb5a3871b500f65bdfafe0136f9667deae06'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x867ffb5a3871b500f65bdfafe0136f9667deae06'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: team
  source: '0x867ffb5a3871b500f65bdfafe0136f9667deae06'
  file: LocalEthereumEscrows.sol
  has: /// @title localethereum.com
  says: the verified source names the team's site
  lines:
  - 9
  - 10
  for:
  - project
- id: direct-release
  source: '0x867ffb5a3871b500f65bdfafe0136f9667deae06'
  file: LocalEthereumEscrows.sol
  has: require(msg.sender == _seller, "Must be seller");
  says: release lets the seller releases the escrow to the buyer by a direct call from that party, with no signature
  lines:
  - 199
  - 200
  for:
  - action
  - evidence-2
  - justification
  - what
- id: relay-release
  source: '0x867ffb5a3871b500f65bdfafe0136f9667deae06'
  file: LocalEthereumEscrows.sol
  has: doRelease(_tradeID, _seller, _buyer, _value, _fee, _additionalGas)
  says: the signed instruction runs the same doRelease that release runs
  line: 440
  for:
  - justification
  - what
- id: direct-disable
  source: '0x867ffb5a3871b500f65bdfafe0136f9667deae06'
  file: LocalEthereumEscrows.sol
  has: require(msg.sender == _buyer, "Must be buyer");
  says: disableSellerCancel lets the buyer marks the trade paid by a direct call from that party, with no signature
  lines:
  - 217
  - 218
  for:
  - action
  - evidence-2
  - justification
  - what
- id: relay-disable
  source: '0x867ffb5a3871b500f65bdfafe0136f9667deae06'
  file: LocalEthereumEscrows.sol
  has: doDisableSellerCancel(_tradeID, _seller, _buyer, _value, _fee, _additionalGas)
  says: the signed instruction runs the same doDisableSellerCancel that disableSellerCancel runs
  line: 431
  for:
  - justification
  - what
- id: direct-bcancel
  source: '0x867ffb5a3871b500f65bdfafe0136f9667deae06'
  file: LocalEthereumEscrows.sol
  has: require(msg.sender == _buyer, "Must be buyer");
  says: buyerCancel lets the buyer cancels by a direct call from that party, with no signature
  lines:
  - 235
  - 236
  for:
  - action
  - evidence-2
  - justification
  - what
- id: relay-bcancel
  source: '0x867ffb5a3871b500f65bdfafe0136f9667deae06'
  file: LocalEthereumEscrows.sol
  has: doBuyerCancel(_tradeID, _seller, _buyer, _value, _fee, _additionalGas)
  says: the signed instruction runs the same doBuyerCancel that buyerCancel runs
  line: 434
  for:
  - justification
  - what
- id: direct-scancel
  source: '0x867ffb5a3871b500f65bdfafe0136f9667deae06'
  file: LocalEthereumEscrows.sol
  has: require(msg.sender == _seller, "Must be seller");
  says: sellerCancel lets the seller cancels by a direct call from that party, with no signature
  lines:
  - 253
  - 254
  for:
  - action
  - evidence-2
  - justification
  - what
- id: relay-scancel
  source: '0x867ffb5a3871b500f65bdfafe0136f9667deae06'
  file: LocalEthereumEscrows.sol
  has: doSellerCancel(_tradeID, _seller, _buyer, _value, _fee, _additionalGas)
  says: the signed instruction runs the same doSellerCancel that sellerCancel runs
  line: 443
  for:
  - justification
  - what
- id: direct-sreq
  source: '0x867ffb5a3871b500f65bdfafe0136f9667deae06'
  file: LocalEthereumEscrows.sol
  has: require(msg.sender == _seller, "Must be seller");
  says: sellerRequestCancel lets the seller requests to cancel by a direct call from that party, with no signature
  lines:
  - 271
  - 272
  for:
  - action
  - evidence-2
  - justification
  - what
- id: relay-sreq
  source: '0x867ffb5a3871b500f65bdfafe0136f9667deae06'
  file: LocalEthereumEscrows.sol
  has: doSellerRequestCancel(_tradeID, _seller, _buyer, _value, _fee, _additionalGas)
  says: the signed instruction runs the same doSellerRequestCancel that sellerRequestCancel runs
  line: 446
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-867ffb5a, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: LocalEthereum escrow: batchRelay accepts signed buyer or seller instructions recovered with plain
    ecrecover, each with a direct-call twin; a migrated party loses only the signed path. resolveDispute (signature
    only, PQ-16) and the relayer key (PQ-17) are covered by cards already filed for the address. whose and project
    unestablished; the card makes no claim about activity (the dossier''s figure conflicts with the old row''s).
    INFORMATIONAL PQ-19; refuter agreed.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: source lines 427/436/717 show relayed instructions need ecrecover of buyer/seller; direct release/cancel functions at 199-271 remain; other cards for the address cover different issues"
  claims: "f58aa0f4b3cf06d941f301669527ab39b1ffbced6bc8285e16dfebf77033d251"
related: []
---

## What happens

A buyer or seller can send escrow instructions by a direct call or by an ECDSA-signed message that anyone can relay. A party whose account takes real code can no longer sign them; the direct calls stay, and an EIP-7702 delegation keeps working.

## Evidence

- [batchRelay](https://etherscan.io/address/0x867ffb5a3871b500f65bdfafe0136f9667deae06#code) recovers each signer with ECDSA and runs the instruction only if the signer is the trade's buyer or seller.
- [release](https://etherscan.io/address/0x867ffb5a3871b500f65bdfafe0136f9667deae06#code) and the other party functions do the same acts for a caller that is the buyer or seller, with no signature.

## Reviewer notes

### Mechanism

batchRelay (lines 288-318) calls relay for each instruction. relay (406-452) takes the signer from getRelayedSender (659-676), which recovers a signature over (tradeID, instruction byte, maximumGasPrice) with recoverAddress, a plain ecrecover (717). A recovered buyer may send instructions 1 and 2, a recovered seller 3, 4 and 5; each runs the same do* function as the direct call (release 199, disableSellerCancel 217, buyerCancel 235, sellerCancel 253, sellerRequestCancel 271), which requires msg.sender to be that party. Under EIP-8151 a party with real code recovers no address, so its signed instruction is not accepted; its direct calls still work. The code has no ERC-1271 branch.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a party with code: no isValidSignature selector in the code (checks), and relay has no such branch (lines 406-452).
- Ruled out: a direct twin missing: all five relayed instructions (1-5) have one, each requiring msg.sender to be the party (lines 199, 217, 235, 253, 271). Instruction 6 (resolve) is not relayed; resolveDispute needs the party's signature and has no direct twin: that is the separate PQ-16 card of this address.
- Ruled out: the relayer key that createEscrow checks (line 126): a stored key the owner replaces with setRelayer; separate PQ-17 card of this address, not this notice.
- Ruled out: a break with nobody migrating: recoverAddress is the compiler's ecrecover with no gas amount in the source (line 717); the scanner found no constant gas (scan.codes ec_gas_const null).
- Ruled out: copy: 0xdc674cb497ba6202876aafa6064e7bfefad1b9b0 runs the same code with its own state; not read for this card.
- Ruled out: activity and whose money: the card states neither; the dossier shows no call in the last 90 days, but no check backs it here, and the balance mixes collected fees with escrowed ether.
- Ruled out: payout by transfer (lines 179-182, 479) to a party with real code: the same for direct calls, so not what this notice is about.
- Ruled out: a batch carrying a migrated party's signed instruction: it recovers no signer, reaches line 449 and reverts unless the sender is the seller, as a bad signature does today.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
