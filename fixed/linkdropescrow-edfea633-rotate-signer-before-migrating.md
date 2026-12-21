---
id: linkdropescrow-edfea633-rotate-signer-before-migrating
format: 2
title: Linkdrop escrow refuses direct deposits if its relayer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the relayer's account takes real code; the owner can add a new relayer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xedfea6336c922f896c7e09ba282beb0cb4476675'
  name: LinkdropEscrow
  project: linkdrop
  code: verified
  code_url: https://etherscan.io/address/0xedfea6336c922f896c7e09ba282beb0cb4476675#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8829febc9ee0fa534e5f650692fcf8d9efa09e56'
value:
  usd: 41
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new relayer key with setRelayer before the current relayer's account moves to real code.
evidence_level: source
checks:
- id: fee-recover
  source: '0xedfea6336c922f896c7e09ba282beb0cb4476675'
  file: LinkdropEscrow.sol
  line: 1794
  has: address signer = ECDSA.recover(prefixedHash_, feeAuthorization_);
  says: the fee authorization is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: fee-relayer
  source: '0xedfea6336c922f896c7e09ba282beb0cb4476675'
  file: LinkdropEscrow.sol
  line: 1795
  has: return relayers[signer];
  says: the fee authorization counts only if its signer is a stored relayer
  for:
  - evidence-1
  - justification
  - what
- id: deposit-req
  source: '0xedfea6336c922f896c7e09ba282beb0cb4476675'
  file: LinkdropEscrow.sol
  line: 2016
  has: 'require(feesAuthorized_, "LinkdropEscrow: Fees not authorized.");'
  says: deposit requires a relayer's fee authorization
  for:
  - what
- id: deposit-eth-req
  source: '0xedfea6336c922f896c7e09ba282beb0cb4476675'
  file: LinkdropEscrow.sol
  line: 2051
  has: require(feesAuthorized_, "Fees not authorized.");
  says: depositETH requires a relayer's fee authorization
  for:
  - what
- id: zero-fails
  source: '0xedfea6336c922f896c7e09ba282beb0cb4476675'
  file: LinkdropEscrow.sol
  lines:
  - 842
  - 844
  has: return (address(0), RecoverError.InvalidSignature);
  says: a recovery that returns nothing is an error, so recover reverts
  for:
  - what
- id: set-relayer
  source: '0xedfea6336c922f896c7e09ba282beb0cb4476675'
  file: LinkdropEscrow.sol
  lines:
  - 1949
  - 1955
  has: relayers[relayer_] = active_;
  says: setRelayer adds or removes a relayer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-relayer-owner
  source: '0xedfea6336c922f896c7e09ba282beb0cb4476675'
  file: LinkdropEscrow.sol
  line: 1952
  has: ) public onlyOwner {
  says: only the owner can call setRelayer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xedfea6336c922f896c7e09ba282beb0cb4476675'
  fn: owner()(address)
  is: '0x8829febc9ee0fa534e5f650692fcf8d9efa09e56'
  says: the owner that can set relayers
  for:
  - action
  - evidence-2
  - justification
- id: relayer
  call: '0xedfea6336c922f896c7e09ba282beb0cb4476675'
  fn: relayers(address)(bool)
  args:
  - '0x5f34815add697d7de0a8b850f23905cf12b4bdc0'
  is: true
  says: the constructor's relayer is a stored relayer at the block
  for:
  - action
  - what
- id: relayer-code
  code: '0x5f34815add697d7de0a8b850f23905cf12b4bdc0'
  is: empty
  says: the relayer's account has no code at the block
  for:
  - what
- id: team
  source: '0xedfea6336c922f896c7e09ba282beb0cb4476675'
  file: LinkdropEscrow.sol
  line: 1975
  has: '@contact https://www.linkdrop.io'
  says: the verified source names Linkdrop as its team
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-edfea633, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LinkdropEscrow: deposit and depositETH need a fee authorisation whose ECDSA recovery is a stored
    relayer (no ERC-1271), so they fail once that relayer''s account takes real code; the live owner can add a replacement
    with setRelayer first. A migration notice (PQ-17), re-rated from the old LOW to INFORMATIONAL. The refuter agreed.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deposit and depositETH require verifyFeeAuthorization, which returns relayers[ECDSA.recover(...)] (LinkdropEscrow.sol:1794-1795, 2016, 2051); onlyOwner setRelayer (1949-1955) can add a key"
  claims: "1e16fc54ebfa46508272e691baf11c22318fdf29c3d515757b4656a4097b225b"
related: []
---

## What happens

Linkdrop's escrow takes direct token and ETH deposits only with a fee authorization signed by a relayer key it stores. If the relayer's account takes real code, those deposits are refused until the owner adds another key; an EIP-7702 delegation keeps working. Today's relayer has no code.

## Evidence

- [verifyFeeAuthorization](https://etherscan.io/address/0xedfea6336c922f896c7e09ba282beb0cb4476675#code) recovers the fee signature with ECDSA and accepts it only if the signer is a stored relayer.
- [setRelayer](https://etherscan.io/address/0xedfea6336c922f896c7e09ba282beb0cb4476675#code) lets the owner add or remove relayer keys.

## Reviewer notes

### Mechanism

deposit (line 2006) and depositETH (line 2041) call verifyFeeAuthorization (lines 1774-1796), which recovers the signer of the fee terms with ECDSA.recover and returns relayers[signer]; both require it (lines 2016, 2051). Under EIP-8151 a relayer whose account has real code recovers nothing: tryRecover returns address(0) and InvalidSignature (lines 842-844) and recover reverts, so these deposits fail. The constructor set relayer 0x5f34815add697d7de0a8b850f23905cf12b4bdc0 (relayers() true at the block; no code, nonce 0). setRelayer (lines 1949-1955) is onlyOwner; owner() is the EOA 0x8829febc9ee0fa534e5f650692fcf8d9efa09e56. redeem, redeemRecovered, refund and depositWithAuthorization check the relayer as msg.sender, which keeps working when its account has code; cancel is a direct call by the depositor. ETH payouts use a call with all gas (line 1656).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the link key recovered in redeem and redeemRecovered (lines 1799-1804): it is a fresh key whose address is the transfer id, not an account that migrates.
- Ruled out: the sender's signature in redeemRecovered: SignatureChecker asks a signer with code through ERC-1271 after ECDSA fails (lines 1518-1528), and the sender can cancel by a direct call.
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin's ecrecover with all gas, and no replay of this address is listed.
- Ruled out: a shared key: the relayer's other powers (redeem, refund, depositWithAuthorization) are msg.sender checks that keep working if its account has code.
- Ruled out: who owns the tokens held: accruedFees is 0 for cbBTC and USDT, so the owner's fee withdrawal does not reach them; whose deposits they are, if any, is not read, so whose is left empty.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
