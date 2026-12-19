---
id: scratchsalevault-80b42bdf-entry-by-own-signature-only
format: 2
title: Ticket buyers whose accounts take real code can no longer buy tickets
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a buyer that moves its account to real code; its deposit stays withdrawable.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x80b42bdf85045e147f07af8a391012bdf6849c63'
  name: ScratchSaleVault
  code: verified
  code_url: https://etherscan.io/address/0x80b42bdf85045e147f07af8a391012bdf6849c63#code
  copies: 3
  family: fe65dd8decca18c2e72288cd95ff8108
  upgradeable: 'no'
  admin: '0xdab03c44b3183c60a4477df50436e642b026cc29'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell buyers to mint their tickets before moving their accounts to real code; withdraw needs no signature.
evidence_level: source
checks:
- id: recover
  source: '0x80b42bdf85045e147f07af8a391012bdf6849c63'
  file: src/ScratchSaleVault.sol
  line: 142
  has: if (ECDSA.recover(hashPermit(permit), signature) != permit.signer) revert InvalidPermit();
  says: a mint needs an ECDSA signature that recovers the signer named in the permit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sender
  source: '0x80b42bdf85045e147f07af8a391012bdf6849c63'
  file: src/ScratchSaleVault.sol
  lines:
  - 136
  - 137
  has: if (msg.sender != permit.signer && msg.sender != authorizedRelayer) revert UnauthorizedRelayer();
  says: the signer itself or the relayer may call, and the recipient must be the signer; both still need the signature
  for:
  - evidence-1
  - what
- id: mintpaid
  source: '0x80b42bdf85045e147f07af8a391012bdf6849c63'
  file: src/ScratchSaleVault.sol
  lines:
  - 146
  - 156
  has: TICKET.mintPaid(permit.recipient, count);
  says: the mint debits the signer's vault balance and mints paid tickets
  for:
  - what
- id: deposit
  source: '0x80b42bdf85045e147f07af8a391012bdf6849c63'
  file: src/ScratchSaleVault.sol
  line: 179
  has: vaultBalanceOf[account] += amount;
  says: ETH sent in is credited to the sender's own vault balance
  for:
  - what
  - whose
- id: withdraw
  source: '0x80b42bdf85045e147f07af8a391012bdf6849c63'
  file: src/ScratchSaleVault.sol
  lines:
  - 90
  - 101
  has: '(bool ok,) = payable(msg.sender).call{value: amount}("");'
  says: withdraw sends the caller's own balance back with no signature
  for:
  - action
  - evidence-2
  - justification
- id: onlyvault
  source: '0x80b42bdf85045e147f07af8a391012bdf6849c63'
  file: src/CosmicScratchTicket.sol
  line: 60
  has: if (msg.sender != saleVault) revert NotSaleVault();
  says: only the configured sale vault mints paid tickets
  for:
  - what
- id: salevault
  call: '0xd896842930c965a38aa9dda0fa6813cb46a5c477'
  fn: saleVault()(address)
  is: '0x80b42bdf85045e147f07af8a391012bdf6849c63'
  says: the ticket's sale vault is this address
  for:
  - what
- id: paid
  call: '0xd896842930c965a38aa9dda0fa6813cb46a5c477'
  fn: paidMinted()(uint256)
  is: '0'
  says: no paid ticket has been minted
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x80b42bdf85045e147f07af8a391012bdf6849c63'
  is: '0'
  says: the vault holds no ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-21
reviews:
- who: r-80b42bdf, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ScratchSaleVault: mintWithPermit, the only way to buy paid tickets, needs an ECDSA signature
    recovering to the buyer; withdraw needs none: INFORMATIONAL under PQ-21 (was LOW). No paid ticket sold yet.
    Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWithPermit needs ECDSA.recover == signer even for a direct call (ScratchSaleVault.sol:137,142), only this vault mints paid (Ticket:60), withdraw is unsigned (90-101)"
  claims: "bdd824c631961291b97abc4bcc572334cd52777a9c83ce7d99dba6dd9215fc35"
related: []
---

## What happens

This vault, the ticket's only paid minter, sells Cosmic Scratch Tickets for deposited ETH. Each sale needs the buyer's own ECDSA signature, even if the buyer calls. A buyer whose account takes real code cannot buy; a 7702 delegation still works. No paid ticket is minted yet; the vault holds no ETH.

## Evidence

- [mintWithPermit](https://etherscan.io/address/0x80b42bdf85045e147f07af8a391012bdf6849c63#code) requires that ECDSA recovers the buyer named in the permit, whoever calls.
- [withdraw](https://etherscan.io/address/0x80b42bdf85045e147f07af8a391012bdf6849c63#code) returns a buyer's deposit to the caller with no signature.

## Reviewer notes

### Mechanism

mintWithPermit (ScratchSaleVault.sol 131-159) lets the signer itself or the authorized relayer call, requires recipient == signer, checks the signer's nonce, and requires ECDSA.recover(hashPermit(permit), signature) == permit.signer (line 142) with no ERC-1271 branch. It then debits the signer's vault balance and calls TICKET.mintPaid. CosmicScratchTicket.mintPaid (line 60) accepts only saleVault, which is this address at the block, so no other function mints paid tickets. withdraw (90-104) sends the caller's own balance with a plain call forwarding all gas, so a buyer that migrated keeps its deposit. The owner can only change the relayer and claim proceeds; neither mints for a buyer.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a direct path: msg.sender == signer still needs the signature (line 137 then 142); no other function calls mintPaid.
- Ruled out: an ERC-1271 path: ECDSA.recover only, line 142.
- Ruled out: a closed sale: no pause or end flag in the code; paidMinted is 0 of a cap of 50,000 at the block, and the ticket's saleVault is this address.
- Ruled out: locked funds: withdraw needs no signature and forwards all gas (line 100).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
