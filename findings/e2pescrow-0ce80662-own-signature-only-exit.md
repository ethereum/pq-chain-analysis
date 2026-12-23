---
id: e2pescrow-0ce80662-own-signature-only-exit
format: 2
title: Eth2Phone escrow recipients go unpaid if the transit account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the transit account takes real code; the verifier alone submits the payout, so the key
  holder cannot vouch.
category: migration-notice
pattern: PQ-16
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ce80662769f22fd161e5e92cfc82121c835e097'
  name: e2pEscrow
  project: eth2phone
  code: verified
  code_url: https://etherscan.io/address/0x0ce80662769f22fd161e5e92cfc82121c835e097#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf9b6fda0583b541413b1f6ed41302e6ca3ac40cf'
value:
  usd: 3834
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Complete the payout before adding any real code to the transit account; afterwards the depositor can only
  cancel.
evidence_level: source
checks:
- id: wgate
  source: '0x0ce80662769f22fd161e5e92cfc82121c835e097'
  file: e2pEscrow.sol
  lines:
  - 433
  - 455
  has: onlyVerifier // only through verifier can withdraw transfer;
  says: only the verifier may send the withdrawal, and only while not paused or stopped
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x0ce80662769f22fd161e5e92cfc82121c835e097'
  file: e2pEscrow.sol
  lines:
  - 395
  - 397
  has: address retAddr = ecrecover(prefixedHash, _v, _r, _s);
  says: the payout's signature check recovers the signer of a hash of the recipient's address with the ecrecover
    precompile
  for:
  - evidence-1
  - what
- id: compare
  source: '0x0ce80662769f22fd161e5e92cfc82121c835e097'
  file: e2pEscrow.sol
  lines:
  - 395
  - 397
  has: return retAddr == _transitAddress;
  says: the recovered address must equal the transit address the depositor named when depositing
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x0ce80662769f22fd161e5e92cfc82121c835e097'
  file: e2pEscrow.sol
  lines:
  - 452
  - 455
  has: _recipient.transfer(transferOrder.amount);
  says: on a passing check the escrow deletes the transfer and pays its amount to the recipient's address
  for:
  - evidence-1
  - what
- id: cancel-guard
  source: '0x0ce80662769f22fd161e5e92cfc82121c835e097'
  file: e2pEscrow.sol
  lines:
  - 361
  - 365
  has: require(msg.sender == transferOrder.from);
  says: only the transfer's depositor may cancel it
  for:
  - action
  - evidence-2
  - what
- id: cancel-pay
  source: '0x0ce80662769f22fd161e5e92cfc82121c835e097'
  file: e2pEscrow.sol
  lines:
  - 361
  - 372
  has: msg.sender.transfer(transferOrder.amount);
  says: cancelling deletes the transfer and returns its amount to the depositor without any signature
  for:
  - action
  - evidence-2
  - what
  - whose
- id: deposit-credit
  source: '0x0ce80662769f22fd161e5e92cfc82121c835e097'
  file: e2pEscrow.sol
  lines:
  - 258
  - 267
  has: safeSub(msg.value, commissionFee)
  says: a deposit credits the transit address with the sent value minus the commission and accrues the commission
    to the verifier
  for:
  - whose
- id: fallback
  source: '0x0ce80662769f22fd161e5e92cfc82121c835e097'
  file: e2pEscrow.sol
  lines:
  - 464
  - 466
  has: revert();
  says: plain sends of ether are refused; deposits enter only through the deposit function
  for:
  - whose
- id: verifier-addr
  call: '0x0ce80662769f22fd161e5e92cfc82121c835e097'
  fn: verifier()(address)
  is: '0xa771bd27a03ba3d5102f92832754524d85e626de'
  says: the verifier that may send withdrawals is this address
  for:
  - what
- id: verifier-live
  nonce: '0xa771bd27a03ba3d5102f92832754524d85e626de'
  min: 1
  says: the verifier's account has sent transactions
  for:
  - notes
- id: not-paused
  call: '0x0ce80662769f22fd161e5e92cfc82121c835e097'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: not-stopped
  call: '0x0ce80662769f22fd161e5e92cfc82121c835e097'
  fn: stopped()(bool)
  is: false
  says: the contract is not stopped
  for:
  - what
- id: comm-zero
  call: '0x0ce80662769f22fd161e5e92cfc82121c835e097'
  fn: commissionToWithdraw()(uint256)
  is: '0'
  says: no commission is accrued for the verifier
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0ce80662769f22fd161e5e92cfc82121c835e097'
  is: '2124547770180902846'
  says: the escrow holds 2.12 ETH in deposits
  for:
  - whose
- id: erc1271
  selector: '0x0ce80662769f22fd161e5e92cfc82121c835e097'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code holds no ERC-1271 signature check beside the precompile recovery
  for:
  - notes
- id: team
  source: '0x0ce80662769f22fd161e5e92cfc82121c835e097'
  file: e2pEscrow.sol
  line: 145
  has: Eth2Phone Escrow Contract
  says: the verified source titles the contract Eth2Phone Escrow
  for:
  - project
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0ce80662, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-176, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: An E2P escrow, verified source at the block with a live path (its whole 2.1245 ETH sits in escrowed
    deposits; not paused; the verifier is an active key): the payout needs the transit key''s signature over the
    recipient, submitted by the verifier alone, while only the depositor''s signature-free cancel remains. PQ-16,
    INFORMATIONAL migration notice, impact liveness, unfixed: third-party on the refuter''s fresh read: the loser
    is the recipient, who can neither send the checking transaction (the withdraw is verifier-gated) nor write the
    vouch from outside it; only the verifier could arrange it by calling the transit wallet first, and the recipient
    cannot count on that - the pattern''s own not-covered case, and no-vouch would be wrong since the signer''s
    code can run first in the verifier''s transaction. The refuter agreed after 17 checks. Open: whether any pending
    transit address already holds code (log-only).'
- who: "reader-176"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The verifier-gated withdraw, the recovery-against-transit-address and the signature-free depositor cancel settle the card; the third-party reason follows from who can arrange the vouch."
  claims: "ef1790b8e9c0b7fa303b43e28e3b6594f428afe466f32fcfc9645d66a52ba5a4"
related: []
---

## What happens

The escrow pays out on the transit key's signature over the recipient, submitted by the verifier. If the transit account takes real code the payout fails (an EIP-7702 delegation still works); the depositor can cancel. Its code never runs in that transaction, so it cannot make the check pass.

## Evidence

- [withdraw](https://etherscan.io/address/0x0ce80662769f22fd161e5e92cfc82121c835e097#code) lets only the verifier call it and pays the recipient after ecrecover matches the transit address.
- [cancelTransfer](https://etherscan.io/address/0x0ce80662769f22fd161e5e92cfc82121c835e097#code) returns a deposit to its depositor by a direct call, without any signature.

## Reviewer notes

### Mechanism

deposit(address) credits the transit address the depositor chooses with the sent value minus the commission and accrues the commission to the verifier; the fallback function reverts, so ether enters only this way. A transfer's record is keyed by its transit address and holds the depositor and the amount. withdraw(transitAddress, recipient, v, r, s) requires the caller to be the stored verifier and the contract to be neither paused nor stopped; it recovers the signer of a prefixed hash of the recipient's address with the ecrecover precompile, requires the recovered address to equal the stored transit address, deletes the record and pays the amount to the recipient with a 2,300-gas transfer. verifySignature and verifyTransferSignature are pure views of the same check. cancelTransfer(transitAddress) requires the caller to be the stored depositor, deletes the record and returns the amount without any signature. Under EIP-8151 a transit account with real code makes ecrecover return nothing, so the comparison fails and the withdrawal reverts for that transfer; an EIP-7702 delegation still recovers. Under the amended text only the transit account's own code can vouch for its signature, and the withdrawal never calls the transit address, so the vouch cannot exist unless the verifier calls the transit wallet first in the same transaction. The owner can change the verifier or the fee and pause or unpause; only the owner can stop the contract, and nothing restarts it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a coded transit account: the only signature check is the precompile recovery compared at lines 395-397, and the runtime code holds no ERC-1271 selector.
- Ruled out: A second way to the payout for the recipient: only the verifier may send the withdrawal, and the depositor's cancel pays the depositor, not the recipient (lines 361-370), so the recipient has no direct path.
- Ruled out: A fixed gas cap on the recovery: the check is a plain precompile call that forwards all remaining gas, with no constant cap, so the higher cold price does not stop it.
- Ruled out: A separate failure mode that needs no migration: the amount leaves by a 2,300-gas transfer to a recipient the signature names, so a recipient account whose receive code cannot fit the stipend fails the payout today; this row is the signature check failing for a coded transit account.
- Ruled out: Closure of the path: the contract is neither paused nor stopped, the verifier's account has sent transactions, and only the owner can stop the contract, so the payout path is open.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
