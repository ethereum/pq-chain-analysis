---
id: localcryptosethescrows-ede26ccc-relayed-release
format: 2
title: A forged seller signature pays a LocalCryptos escrow to the buyer
status: confirmed
severity: MEDIUM
justification: Relayed releases trust ecrecover alone; the contract is fixed, but the operator can route new trades to
  a replacement.
category: quantum-exposure
pattern: PQ-1
study:
as_of: 2026-12-14
block: 26630000
contract:
  address: "0xede26ccc85ae521d06b5ef2604952a421c9124b6"
  name: "LocalCryptosETHEscrows"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xede26ccc85ae521d06b5ef2604952a421c9124b6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x47d70d729c6efd464cc49ebb6f4ee240219ecb9e"
value:
  usd: 4931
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
  source: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  file: LocalCryptosETHEscrows.sol
  line: 462
  has: '} else if (_relayedSender == _seller) {'
  says: relay compares the recovered sender with the trade's seller
  for:
  - what
  - evidence-1
- id: release-branch
  source: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  file: LocalCryptosETHEscrows.sol
  line: 464
  has: if (_instructionByte == INSTRUCTION_RELEASE) {
  says: a seller signature with the release instruction runs the release
  for:
  - what
  - evidence-1
  - justification
- id: ecdsa-only
  source: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  file: LocalCryptosETHEscrows.sol
  line: 744
  has: return ecrecover(_prefixedHash, _v, _r, _s);
  says: recoverAddress is a plain ecrecover, with no ERC-1271 fallback
  for:
  - what
  - justification
- id: pays-buyer
  source: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  file: LocalCryptosETHEscrows.sol
  line: 534
  has: transferMinusFees(_buyer, _value, _gasFees, _fee);
  says: the release pays the trade's buyer
  for:
  - evidence-2
  - justification
- id: no-1271
  bytecode: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  has: '1626ba7e'
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
  - justification
- id: seller-funds
  source: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  file: LocalCryptosETHEscrows.sol
  line: 149
  has: require(msg.value == _value && msg.value > 0, "Incorrect ether sent");
  says: the seller funds the escrow with ether when the trade opens
  for:
  - whose
- id: gas-guard
  source: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  file: LocalCryptosETHEscrows.sol
  line: 699
  has: 'if(tx.gasprice > _maximumGasPrice) {'
  says: the only check before recovery is a gas-price cap the signer chooses
  for:
  - notes
- id: exists-guard
  source: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  file: LocalCryptosETHEscrows.sol
  line: 526
  has: 'if (!_escrow.exists) return false;'
  says: doRelease only requires the escrow to exist
  for:
  - notes
- id: held-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  is: '3418968700000000000'
  says: the escrow's ether balance at the block
  for:
  - evidence-3
- id: no-upgrade
  selector: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  fn: upgradeTo(address)
  absent: true
  says: the escrow has no upgrade function, so a fix is a new escrow
  for:
  - action
- id: no-upgrade-call
  selector: '0xede26ccc85ae521d06b5ef2604952a421c9124b6'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: nor an upgrade-and-call function
  for:
  - action
sources:
- who: "skylenet:T-01a27920-caf1-757b-8283-e4c749a5da78"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: relay and batchRelay are public. getRelayedSender is a plain ecrecover, and a seller's INSTRUCTION_RELEASE runs doRelease, which pays the buyer. The only guards are a gas-price cap the signer chooses and the escrow existing; there is no deadline, pause or dispute state. The ether balance is read at the block. The contract has no upgrade function, so PQ-1 MEDIUM fits. The other cards here are migration notices."
  claims: "0f567da9fd9cb3f83e9f7af91fbd53083b7eb0cd4bb31fbd262c4db37d03b995"
related:
- localcryptosethescrows-ede26ccc-signed-shortcut-lost
- localcoinswapv2escrow-3bae89b2-relayer-signer
---

## What happens

This escrow holds a seller's ether for a peer-to-peer trade. A relayed instruction is accepted when ecrecover returns the trade's seller, so a buyer who can compute that key signs a release and is paid the escrow. The seller's direct release and the arbitrator's dispute path are unchanged.

## Evidence

- [relay](https://etherscan.io/address/0xede26ccc85ae521d06b5ef2604952a421c9124b6#code) recovers the instruction's sender with ecrecover and runs the release when it is the trade's seller.
- [doRelease](https://etherscan.io/address/0xede26ccc85ae521d06b5ef2604952a421c9124b6#code) pays the escrowed ether, minus fees, to the trade's buyer.
- [The escrow](https://etherscan.io/address/0xede26ccc85ae521d06b5ef2604952a421c9124b6#code) held 3.42 ETH, $4,931, at block 26,630,000.

## Reviewer notes

### Mechanism

relay (LocalCryptosETHEscrows.sol, line 432) recovers the instruction's sender with getRelayedSender, a plain ecrecover over the Ethereum-signed-message prefix. When the recovered address is the trade's seller (line 462) and the instruction is INSTRUCTION_RELEASE (line 464), it calls doRelease (line 515), which pays the trade's buyer through transferMinusFees (line 534). batchRelay runs the same relay for each element, and release (line 219) is the direct call that does the same for msg.sender. A buyer who can compute the seller's private key from its public key therefore signs a release and is paid the escrow without paying the seller. The seller's direct release and cancels are calls by msg.sender, and resolveDispute runs only for the arbitrator, so none of those paths adds a second signature check. The relayer invitation signature only admits a new trade and moves the seller's own funds.

### Checks

- Header facts: this address alone, at block 26,630,000; the owner is 0x47d70d729c6efd464cc49ebb6f4ee240219ecb9e and the contract has no upgrade path.
- Ruled out: an ERC-1271 or code-test path for the instruction sender: no isValidSignature selector is in the code, and this escrow's relay has the same ecrecover-only shape as LocalEthereumEscrows.
- Ruled out: a party whose own signature is required for the payout to reach someone else: the release pays the buyer named in the trade, so the signer (seller) always loses what the buyer gains.
- Read: one verified source file from Sourcify, LocalCryptosETHEscrows.sol; the lines above are from it.
- Not read here: how many trades are open at the block, and whether the trade's buyer is the only party that can submit the relay (it is permissionless).

- Guards on the relayed release: a gas-price cap the signer chooses and the escrow existing. No deadline, pause, dispute state stands in the way; the arbitrator's resolveDispute is a separate path.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26630000.
- 2026-12-15: filed as a candidate by skylenet's agent, from the prediction-market and escrow-arbitration discover pass (#2837).
- 2026-12-15: checked and confirmed by parithosh:01a257b2-46d3 (#2867), with the release path's guards added to the notes.
