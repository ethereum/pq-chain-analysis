---
id: xpsrdeposit-b668bdbb-rotate-signer-before-migrating
format: 2
title: XPSR deposit signer must be replaced before its key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Withdrawals stop if the signer key's account takes real code; the owner can set a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb668bdbb7dc16417aeaf93f8c7dbe1062a1ab58c'
  name: XPSRDeposit
  label: 'deployed by XPSR-24: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0xb668bdbb7dc16417aeaf93f8c7dbe1062a1ab58c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcc9b5d0fac5c2b9bed68341c79c23d34a8e72a9c'
value:
  usd: 3284
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setSignerAddress before moving the current signer key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb668bdbb7dc16417aeaf93f8c7dbe1062a1ab58c'
  file: XPSRDeposit.sol
  line: 66
  has: signerAddress == ECDSA.recover(_messageHash, _signature)
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0xb668bdbb7dc16417aeaf93f8c7dbe1062a1ab58c'
  file: XPSRDeposit.sol
  line: 155
  has: checkSigned(msg.sender, _value, _nonce, _msgHash, _signature)
  says: withdraw requires the signer's signature
  for:
  - what
- id: credit
  source: '0xb668bdbb7dc16417aeaf93f8c7dbe1062a1ab58c'
  file: XPSRDeposit.sol
  line: 104
  has: totalDeposit[msg.sender] = totalDeposit[msg.sender] + msg.value;
  says: deposits are credited to each depositor
  for:
  - whose
- id: setter
  source: '0xb668bdbb7dc16417aeaf93f8c7dbe1062a1ab58c'
  file: XPSRDeposit.sol
  lines:
  - 140
  - 145
  has: function setSignerAddress(address _newSigner) external onlyOwner
  says: the owner can replace the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0xb668bdbb7dc16417aeaf93f8c7dbe1062a1ab58c'
  fn: owner()(address)
  is: '0xCC9B5D0FAC5c2B9bEd68341C79c23D34A8e72A9c'
  says: the owner is a set, non-zero address
  for:
  - action
  - justification
- id: deplive
  call: '0xb668bdbb7dc16417aeaf93f8c7dbe1062a1ab58c'
  fn: isDepositLive()(bool)
  is: 'false'
  says: deposits are closed
  for:
  - what
- id: wlive
  call: '0xb668bdbb7dc16417aeaf93f8c7dbe1062a1ab58c'
  fn: isWithdrawLive()(bool)
  is: 'true'
  says: withdrawals are open
  for:
  - what
- id: vault
  call: '0xb668bdbb7dc16417aeaf93f8c7dbe1062a1ab58c'
  fn: xpsrVault()(uint256)
  is: '0'
  says: nothing is booked to the operator's vault
  for:
  - what
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb668bdbb7dc16417aeaf93f8c7dbe1062a1ab58c'
  is: '1820000000000000000'
  says: the contract holds 1.82 ETH
  for:
  - what
  - whose
- id: threshold
  call: '0xcc9b5d0fac5c2b9bed68341c79c23d34a8e72a9c'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner Safe needs 2 signatures
  for:
  - justification
- id: owners
  call: '0xcc9b5d0fac5c2b9bed68341c79c23d34a8e72a9c'
  fn: isOwner(address)(bool)
  says: the active key 0x2e0e...d395 is a Safe owner
  args:
  - '0x2e0e10ea1ee4f224dba59a834085b13453b4d395'
  is: 'true'
  for:
  - justification
- id: safe-nonce
  call: '0xcc9b5d0fac5c2b9bed68341c79c23d34a8e72a9c'
  fn: nonce()(uint256)
  is: '57'
  says: the Safe has executed 57 transactions
  for:
  - justification
- id: owner1-nonce
  nonce: '0x2e0e10ea1ee4f224dba59a834085b13453b4d395'
  min: 100
  says: an owner key is active
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b668bdbb, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: should be liveness, not funds-locked; withdrawals only stop until the live 2-of-3 owner
    Safe calls setSignerAddress, and the exit is a full-gas call (the card was edited after this answer)'
- who: reader-29, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: XPSRDeposit (verified): depositors are repaid only by a withdrawal signed by the stored signer
    (no ERC-1271); the owner, a working 2-of-3 Safe whose owners are live accounts, can set a new signer with setSignerAddress.
    Deposits closed, withdrawals open; holds 1.82 ETH of deposits. Re-rated from LOW to INFORMATIONAL PQ-17. The
    refuter''s objection is taken: impact is liveness, not funds-locked (withdrawals stop only until the owner sets
    a new signer, and pay by a normal call).'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Withdrawals need a signature from the one stored signer, an EOA with no code at the block, which the owner, a live 2-of-3 Safe, can replace with setSignerAddress; INFORMATIONAL PQ-17 with liveness impact follows the rules, and every claim is backed by checks that passed on the node."
  claims: "641288dfad8414eb3eb42cfe968838b93a3a518be5bce4a12e90926858058c7e"
related: []
---

## What happens

XPSR's deposit contract repays depositors only with a withdrawal signed by one stored signer key. Deposits are closed, withdrawals open; it holds 1.82 ETH of deposits. If the signer's account takes real code, withdrawals fail until the owner sets a new signer; an EIP-7702 delegation still works.

## Evidence

- [checkSigned](https://etherscan.io/address/0xb668bdbb7dc16417aeaf93f8c7dbe1062a1ab58c#code) requires the recovered address to equal the stored signer; setSignerAddress lets the owner replace it.

## Reviewer notes

### Mechanism

withdraw (lines 147-164) runs checkSigned (lines 51-70): the message hash must be the signed-message hash of (caller, nonce, value) and ECDSA.recover of the signature must equal signerAddress (slot 2, 0xc2a3...ba43 at the block). It then pays the caller's whole totalDeposit with a call forwarding all gas. xpsrDeposit uses the same check but deposits are off. setSignerAddress (lines 140-145) is onlyOwner; the owner is a contract (a Safe-style proxy) at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: checkSigned compares only the ECDSA-recovered address (lines 65-68).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA.recover uses the precompile with all gas.
- Ruled out: an owner path that pays depositors: withdrawVault pays only xpsrVault, which is 0, to the owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
