---
id: vault-9cde019f-fixed-signer
format: 2
title: Harpie Vault users cannot change recipient if server signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if Harpie moves its server signer to real code; stored assets still go to the set recipient.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9cde019f455b9a3c33d95912edceabbe0cad3444'
  name: Vault
  label: 'Harpie: Vault'
  code: verified
  code_url: https://etherscan.io/address/0x9cde019f455b9a3c33d95912edceabbe0cad3444#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 6419
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the server signer an ordinary account (an EIP-7702 delegation keeps working); it is fixed in the code.
evidence_level: source
checks:
- id: recover
  source: '0x9cde019f455b9a3c33d95912edceabbe0cad3444'
  file: contracts/Vault.sol
  line: 92
  has: require(data.toEthSignedMessageHash().recover(_signature) == serverSigner
  says: a recipient change needs the server signer's ECDSA signature
  for:
  - evidence-1
  - justification
  - what
- id: fixed
  source: '0x9cde019f455b9a3c33d95912edceabbe0cad3444'
  file: contracts/Vault.sol
  line: 45
  has: address private immutable serverSigner;
  says: the server signer is an immutable
  for:
  - action
  - evidence-1
  - justification
  - what
- id: wd20
  source: '0x9cde019f455b9a3c33d95912edceabbe0cad3444'
  file: contracts/Vault.sol
  lines:
  - 146
  - 157
  has: require(_recipientAddress[_originalAddress] == msg.sender
  says: the registered recipient withdraws without a signature
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: log20
  source: '0x9cde019f455b9a3c33d95912edceabbe0cad3444'
  file: contracts/Vault.sol
  lines:
  - 110
  - 114
  has: _erc20WithdrawalAllowances[_originalAddress][_erc20Address].amountStored += _amount.toUint128();
  says: stored tokens are credited to the user they came from
  for:
  - what
  - whose
- id: pushsigner
  bytecode: '0x9cde019f455b9a3c33d95912edceabbe0cad3444'
  has: 90507f0000000000000000000000000f68b96058346da4e8e2403a3a0f971897f98916
  says: the server signer immutable in the runtime code
  for:
  - action
- id: signercode
  code: '0x0f68b96058346da4e8e2403a3a0f971897f98916'
  is: empty
  says: the server signer is an ordinary account today
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-9cde019f, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Harpie Vault: changing a user''s recipient needs serverSigner''s ECDSA signature, a private immutable
    (the recovery is compared with the literal 0x0f68b960..., read in the bytes), no setter, no ERC-1271, no direct
    bypass; the recipient already set still withdraws unsigned: liveness. Re-rated MEDIUM to INFORMATIONAL, PQ-17.
    Refuter agreed.'
related: []
---

## What happens

Harpie's Vault holds tokens taken from users' protected wallets; a user changes who may withdraw them only with an ECDSA signature from a server signer fixed at deployment. If that signer's account takes real code, recipients can no longer be changed; the set recipient still withdraws.

## Evidence

- [changeRecipientAddress](https://etherscan.io/address/0x9cde019f455b9a3c33d95912edceabbe0cad3444#code) requires the recovered signer to be serverSigner, an immutable.
- [withdrawERC20](https://etherscan.io/address/0x9cde019f455b9a3c33d95912edceabbe0cad3444#code) pays the registered recipient with no signature.

## Reviewer notes

### Mechanism

changeRecipientAddress (Vault.sol 86-97) hashes the caller, new recipient, expiry, nonce, vault and chain id, recovers it with OpenZeppelin ECDSA and requires serverSigner, a private immutable set in the constructor (45, 72). In the runtime code, the address pushed right after ADDRESS and CHAINID in that function is 0x0f68b96058346da4e8e2403a3a0f971897f98916, an ordinary account with nonce 0. No function replaces it. withdrawERC20 and withdrawERC721 (146-172) pay the registered recipient for a fee with no signature; setupRecipientAddress (79-82) sets a first recipient by direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: changeRecipientAddress uses ECDSA.recover only.
- Ruled out: a lock of stored assets: withdrawals by the set recipient need no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
