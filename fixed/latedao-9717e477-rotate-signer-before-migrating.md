---
id: latedao-9717e477-rotate-signer-before-migrating
format: 2
title: LateDAO ticket mints stop if the signing account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signing account takes real code, and the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9717e477cc5869a4a228361492b9bf7b8db58582'
  name: LateDAO
  code: verified
  code_url: https://etherscan.io/address/0x9717e477cc5869a4a228361492b9bf7b8db58582#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8d57bc86230751516bf6bd50091aef69ef75e7a2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Replace the signing key with updateSignerAddress, or switch the check off, before the signing account takes
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x9717e477cc5869a4a228361492b9bf7b8db58582'
  file: contracts/LateDAO.sol
  line: 231
  has: return signer == hash.recover(_signature);
  says: the ticket check recovers the signature with ECDSA and compares it with the signer address it is passed
  for:
  - evidence-1
  - justification
  - what
- id: mintcheck
  source: '0x9717e477cc5869a4a228361492b9bf7b8db58582'
  file: contracts/LateDAO.sol
  lines:
  - 172
  - 187
  has: isSignedBySigner(
  says: the mint requires the ticket signed by the stored signerAddress while the owner's bypass flag is false
  for:
  - evidence-1
  - what
- id: signer
  call: '0x9717e477cc5869a4a228361492b9bf7b8db58582'
  fn: signerAddress()(address)
  is: '0x534c0c297a123bb09fa6f5b341f74eb931ace0f3'
  says: the stored signing key at the block, unchanged from the constructor's value
  for:
  - justification
  - what
- id: signercode
  code: '0x534c0c297a123bb09fa6f5b341f74eb931ace0f3'
  is: empty
  says: the signing account has no code at the block, so the ticket check works today
  for:
  - justification
  - what
- id: rotate
  source: '0x9717e477cc5869a4a228361492b9bf7b8db58582'
  file: contracts/LateDAO.sol
  lines:
  - 71
  - 74
  has: function updateSignerAddress(address _address) external onlyOwner
  says: the owner can replace the stored key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bypass
  source: '0x9717e477cc5869a4a228361492b9bf7b8db58582'
  file: contracts/LateDAO.sol
  lines:
  - 66
  - 69
  has: function updateBypassSignatureChecking(bool _status) external onlyOwner
  says: the owner can switch the ticket check off
  for:
  - action
  - evidence-2
  - what
- id: bypassoff
  storage: '0x9717e477cc5869a4a228361492b9bf7b8db58582'
  slot: 11
  is: 0
  says: the ticket check's bypass flag reads false at the block, so the check is on
  for:
  - what
- id: ownercall
  call: '0x9717e477cc5869a4a228361492b9bf7b8db58582'
  fn: owner()(address)
  is: '0x8d57bc86230751516bf6bd50091aef69ef75e7a2'
  says: the owner that can call both setters and reopen the sale
  for:
  - action
  - evidence-2
  - what
- id: ownereoa
  code: '0x8d57bc86230751516bf6bd50091aef69ef75e7a2'
  is: empty
  says: the owner is an externally owned account, so it can still sign and act
  for:
  - action
  - what
- id: ownernonce
  nonce: '0x8d57bc86230751516bf6bd50091aef69ef75e7a2'
  min: 1
  says: the owner has sent transactions, 36 at the block
  for:
  - notes
- id: salestate
  call: '0x9717e477cc5869a4a228361492b9bf7b8db58582'
  fn: state()(uint8)
  is: 3
  says: the sale state reads 3, Finished, at the block, so the mint is closed
  for:
  - what
- id: supply
  call: '0x9717e477cc5869a4a228361492b9bf7b8db58582'
  fn: totalSupply()(uint256)
  is: 6594
  says: 6,594 tokens are minted at the block
  for:
  - what
- id: maxsupply
  call: '0x9717e477cc5869a4a228361492b9bf7b8db58582'
  fn: MAX_SUPPLY()(uint256)
  is: 10000
  says: the supply cap is 10,000, leaving room to mint again
  for:
  - what
- id: reopen
  source: '0x9717e477cc5869a4a228361492b9bf7b8db58582'
  file: contracts/LateDAO.sol
  lines:
  - 61
  - 64
  has: function updateProjectState(ProjectState _newState) external onlyOwner
  says: the owner can set the sale state back
  for:
  - what
- id: saleclosed
  call: '0x9717e477cc5869a4a228361492b9bf7b8db58582'
  fn: mintMyNFT666(uint256,bytes,bytes)
  args:
  - 1
  - 0x
  - 0x
  reverts_with: Sale is not started
  says: a mint at the block reverts on the state check, showing the closed sale
  for:
  - what
- id: minttx
  tx: '0x4684b3af235ec5957f1242910c37c4ee122568b92612872069639dcdc2c6eb25'
  to: '0x9717e477cc5869a4a228361492b9bf7b8db58582'
  ok: true
  says: a transaction to the contract on 2022-02-10 succeeded
  for:
  - evidence-3
- id: mintlog
  logs: '0x9717e477cc5869a4a228361492b9bf7b8db58582'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: 14177405
  to: 14177405
  min: 1
  says: the contract minted tokens from the zero address in that block
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9717e477, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LateDAO ticket mints (verified source): the ticket paths recover a stored signing key (unchanged
    since deployment, a codeless EOA) with plain ecrecover behind a state gate. Re-rated LOW to INFORMATIONAL: PQ-17
    migration notice, dormant but reopenable — state() is Finished and a live mintMyNFT666 call reverts ''Sale is
    not started'', but the live owner EOA (36 transactions) can updateProjectState and 3,406 of 10,000 tokens remain
    unminted; once reopened, the checks fail if the signing account takes real code (the refuter''s executed state-slot
    override walks the call to the live ticket check, proving reopenability and that the bypass flag is false) until
    the owner rotates the key via updateSignerAddress or switches the check off; an EIP-7702 delegation keeps working.
    The dossier''s 90-day activity was a misleading lead: the three latest traced transactions are holders'' ApprovalForAll
    revocations; the ticket path''s real use is the February 2022 mint cited in evidence. 0 ETH held. Author and
    refuter agree (27 re-run checks; the refuter independently corrected its own slot anchor rather than filing
    a false objection); no correction to the draft.'
- who: "reader-88"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check held: cited source lines match, storage layout confirmed (slot 9=3, slot 15=signer, mintLimit[PublicSale]=10), bypass flag false, signer a codeless EOA, owner EOA can rotate or bypass; PQ-17 fits; no duplicate."
  claims: "100e007b9e2b0622fc328564a664638a6da419d854927118988c94a19e3701e7"
related: []
---

## What happens

LateDAO mints to buyers who present a ticket signed by its stored signing key, checked with ECDSA against that address. If that account takes real code, ticket checks fail until the owner replaces the key or switches the check off. The sale is finished; the owner can reopen it with supply left.

## Evidence

- [The mint's ticket check](https://etherscan.io/address/0x9717e477cc5869a4a228361492b9bf7b8db58582#code) recovers the signature with ECDSA and requires it to equal the stored signer address.
- [updateSignerAddress](https://etherscan.io/address/0x9717e477cc5869a4a228361492b9bf7b8db58582#code) replaces the stored key and only the contract's owner can call it; updateBypassSignatureChecking switches the check off.
- The sale minted in practice: [a February 2022 transaction](https://etherscan.io/tx/0x4684b3af235ec5957f1242910c37c4ee122568b92612872069639dcdc2c6eb25) to the contract succeeded, and tokens were minted in its block.

## Reviewer notes

### Mechanism

mintMyNFT666 (LateDAO.sol, lines 149-193) requires the sale state to be WhitelistSale or PublicSale and msg.sender == tx.origin, then, while the owner's bypass flag is false, requires the ticket to be signed for the buyer: isSignedBySigner (lines 224-232) hashes (buyer, ticket), recovers the signature through OpenZeppelin ECDSA (a plain ecrecover, gas forwarded) and compares the result with the stored signerAddress passed at line 183. Under EIP-8151 an ecrecover whose recovered account holds real code returns no address, so the comparison fails and the mint reverts 'Ticket is invalid' until the key changes. signerAddress is storage slot 15 here, set in the constructor (line 49) to 0x534C0c297A123bb09Fa6f5B341F74eB931aCe0f3 and still that address at the block; only updateSignerAddress (lines 72-74, onlyOwner) writes it, and updateBypassSignatureChecking (lines 67-69, onlyOwner) skips the check. owner() is 0x8D57bc86230751516bf6bd50091AEF69Ef75e7a2, an externally owned account with 36 transactions sent; the signing account is an EOA that has never sent one. The storage layout from the verified source anchors the flag's slot: state, price and signerAddress read from slots 9, 10 and 15, and _mintLimit[PublicSale] reads 10 from slot 14, so the bypass flag is slot 11.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for signers whose accounts have code: none; isSignedBySigner compares the raw recovery with the stored address (lines 224-232).
- Ruled out: A signature-free mint route for users: none; the only mints without a ticket are the owner-only airdrop functions (lines 103-146).
- Ruled out: A fixed gas amount on the recovery: none; the check calls ecrecover plainly through the ECDSA library, so the precompile gets all forwarded gas, and the family's scan found no constant gas and lists no replay.
- Ruled out: The finished sale is not closed for good: updateProjectState (owner-only, lines 62-64) can set the state back, 3,406 of the 10,000 tokens remain unminted, and the owner is a live externally owned account.
- Ruled out: The 90-day calls are not mints or owner calls: the three latest traced transactions' receipts show, from this contract, only ApprovalForAll events set to false, token holders revoking approvals.
- Ruled out: The stored key is live and was the only signer: the signing account has no code at the block, and the study's recovery record holds 679 recoveries, all to it, in about a day from 2022-02-10.
- Ruled out: The buyer's account state is not the exposure: the mint's msg.sender == tx.origin gate (line 162) is satisfied by an account with code that sends its own transaction, and the key the check recovers is the signer's, not the buyer's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
