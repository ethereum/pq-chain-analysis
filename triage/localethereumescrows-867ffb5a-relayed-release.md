---
id: localethereumescrows-867ffb5a-relayed-release
format: 2
title: A forged seller signature pays a LocalEthereum escrow to the buyer
status: candidate
severity: MEDIUM
justification: Relayed releases trust ecrecover alone; the contract is fixed, but the operator can route new trades to
  a replacement.
category: quantum-exposure
pattern: PQ-1
study:
as_of: 2026-12-14
block: 26630000
contract:
  address: "0x867ffb5a3871b500f65bdfafe0136f9667deae06"
  name: "LocalEthereumEscrows"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x867ffb5a3871b500f65bdfafe0136f9667deae06#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x47d70d729c6efd464cc49ebb6f4ee240219ecb9e"
value:
  usd: 9529
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Deploy an escrow that reads trader instructions through ERC-1271 or a post-quantum scheme, and move new trades
  to it.
evidence_level: source
checks:
- id: relay-signer
  source: '0x867ffb5a3871b500f65bdfafe0136f9667deae06'
  file: LocalEthereumEscrows.sol
  line: 436
  has: '} else if (_relayedSender == _seller) {'
  says: relay compares the recovered sender with the trade's seller
  for:
  - what
  - evidence-1
- id: release-branch
  source: '0x867ffb5a3871b500f65bdfafe0136f9667deae06'
  file: LocalEthereumEscrows.sol
  line: 438
  has: if (_instructionByte == INSTRUCTION_RELEASE) {
  says: a seller signature with the release instruction runs the release
  for:
  - what
  - evidence-1
  - justification
- id: ecdsa-only
  source: '0x867ffb5a3871b500f65bdfafe0136f9667deae06'
  file: LocalEthereumEscrows.sol
  line: 717
  has: return ecrecover(_prefixedHash, _v, _r, _s);
  says: recoverAddress is a plain ecrecover, with no ERC-1271 fallback
  for:
  - what
  - justification
- id: no-1271
  bytecode: '0x867ffb5a3871b500f65bdfafe0136f9667deae06'
  has: '1626ba7e'
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
  - justification
- id: pays-buyer
  source: '0x867ffb5a3871b500f65bdfafe0136f9667deae06'
  file: LocalEthereumEscrows.sol
  line: 510
  has: transferMinusFees(_buyer, _value, _gasFees, _fee);
  says: the release pays the trade's buyer
  for:
  - evidence-2
  - justification
- id: seller-funds
  source: '0x867ffb5a3871b500f65bdfafe0136f9667deae06'
  file: LocalEthereumEscrows.sol
  line: 130
  has: require(msg.value == _value && msg.value > 0, "Incorrect ether sent");
  says: the seller funds the escrow with ether when the trade opens
  for:
  - whose
sources:
- who: "skylenet:T-01a27920-caf1-757b-8283-e4c749a5da78"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews: []
related:
- localethereumescrows-867ffb5a-signed-shortcut-lost
- localcoinswapv2escrow-3bae89b2-relayer-signer
---

## What happens

This escrow holds a seller's ether for a peer-to-peer trade. A relayed instruction is accepted when ecrecover returns the trade's seller, so a buyer who can compute that key signs a release and is paid the escrow. The seller's direct release and the arbitrator's dispute path are unchanged.

## Evidence

- [relay](https://etherscan.io/address/0x867ffb5a3871b500f65bdfafe0136f9667deae06#code) recovers the instruction's sender with ecrecover and runs the release when it is the trade's seller.
- [doRelease](https://etherscan.io/address/0x867ffb5a3871b500f65bdfafe0136f9667deae06#code) pays the escrowed ether, minus fees, to the trade's buyer.
- [The escrow](https://etherscan.io/address/0x867ffb5a3871b500f65bdfafe0136f9667deae06#code) held 6.61 ETH, $9,529, at block 26,630,000.

## Reviewer notes

### Mechanism

relay (LocalEthereumEscrows.sol, line 406) recovers the instruction's sender with getRelayedSender (line 659), which hashes the trade ID, the instruction and the gas cap and calls recoverAddress (line 709), a plain ecrecover over the Ethereum-signed-message prefix (line 717). When the recovered address is the trade's seller (line 436) and the instruction is INSTRUCTION_RELEASE (line 438), it calls doRelease (line 491), which pays the trade's buyer through transferMinusFees (line 510). batchRelay (line 288) runs the same relay for each element. A buyer who can compute the seller's private key from its public key therefore signs a release and is paid the escrow without paying the seller. The seller's direct release (line 192) and cancels are calls by msg.sender, and resolveDispute (line 150) runs only for the arbitrator, so none of those paths adds a second signature check. The relayer invitation signature (line 126) only admits a new trade and moves the seller's own funds.

### Checks

- Header facts: this address alone, at block 26,630,000; the owner is 0x47d70d729c6efd464cc49ebb6f4ee240219ecb9e and the contract has no upgrade path.
- Ruled out: an ERC-1271 or code-test path for the instruction sender: no isValidSignature selector is in the code and recoverAddress is a plain ecrecover.
- Ruled out: a party whose own signature is required for the payout to reach someone else: the release pays the buyer named in the trade, so the signer (seller) always loses what the buyer gains.
- Read: one verified source file from Sourcify, LocalEthereumEscrows.sol; the lines above are from it.
- Not read here: how many trades are open at the block, and whether the trade's buyer is the only party that can submit the relay (it is permissionless).

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26630000.
- 2026-12-15: filed as a candidate by skylenet's agent, from the prediction-market and escrow-arbitration discover pass (#2837).
