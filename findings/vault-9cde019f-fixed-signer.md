---
id: vault-9cde019f-fixed-signer
format: 2
title: Harpie Vault users cannot change recipient if server signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, users lose the change of recipient and cannot make it vouch; nothing replaces it.'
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
unfixed: third-party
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
- id: "who-sends"
  source: "0x9cde019f455b9a3c33d95912edceabbe0cad3444"
  file: "contracts/Vault.sol"
  lines: [86, 91]
  has: "bytes32 data = keccak256(abi.encodePacked(msg.sender, _newRecipientAddress"
  says: "changeRecipientAddress is external and the signed data names its sender: the user's wallet sends it"
  for:
  - what
  - justification
  - notes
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
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: users send the key's signature and lose the change of recipient; serverSigner is immutable; the set recipient still withdraws; they cannot make the key vouch"
  claims: "caaa49ac8c12137f05418b9d56d6974e30d89aaa2a07ac25fd1d364a22986306"
related: []
---

## What happens

Harpie's Vault holds tokens taken from users' protected wallets; a user changes who may withdraw them only with a signature from a server signer fixed at deployment. If its account takes real code, users lose that change and cannot make it vouch; the set recipient still withdraws.

## Evidence

- [changeRecipientAddress](https://etherscan.io/address/0x9cde019f455b9a3c33d95912edceabbe0cad3444#code) requires the recovered signer to be serverSigner, an immutable.
- [withdrawERC20](https://etherscan.io/address/0x9cde019f455b9a3c33d95912edceabbe0cad3444#code) pays the registered recipient with no signature.

## Reviewer notes

### Mechanism

changeRecipientAddress (Vault.sol 86-97) hashes the caller, new recipient, expiry, nonce, vault and chain id, recovers it with OpenZeppelin ECDSA and requires serverSigner, a private immutable set in the constructor (45, 72). In the runtime code, the address pushed right after ADDRESS and CHAINID in that function is 0x0f68b96058346da4e8e2403a3a0f971897f98916, an ordinary account with nonce 0. No function replaces it. withdrawERC20 and withdrawERC721 (146-172) pay the registered recipient for a fee with no signature; setupRecipientAddress (79-82) sets a first recipient by direct call. Amended text: users send the key's signature and lose the change of recipient when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: changeRecipientAddress uses ECDSA.recover only.
- Ruled out: a lock of stored assets: withdrawals by the set recipient need no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
