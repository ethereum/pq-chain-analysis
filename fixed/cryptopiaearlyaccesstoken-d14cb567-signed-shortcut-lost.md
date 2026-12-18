---
id: cryptopiaearlyaccesstoken-d14cb567-signed-shortcut-lost
format: 2
title: Cryptopia Early-Access holders with real-code accounts lose the relayed path
status: confirmed
severity: INFORMATIONAL
justification: A holder loses the relayed path only by moving that account to real code; direct transfers and approvals
  stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd14cb56763ef92a17d1d26303acb35683ac467d8'
  name: CryptopiaEarlyAccessToken
  code: verified
  code_url: https://etherscan.io/address/0xd14cb56763ef92a17d1d26303acb35683ac467d8#code
  copies: 2
  family: c9385674db89c776c437859f68c7f5a7
  upgradeable: 'no'
  admin: '0xbd8647603ff6d7cf67187c3518472bd44cf3d037'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders whose accounts will take real code to transfer or approve by calling the token directly; the
  relay stops for them.
evidence_level: source
checks:
- id: relay
  source: '0xd14cb56763ef92a17d1d26303acb35683ac467d8'
  file: NativeMetaTransaction.sol
  lines:
  - 33
  - 49
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: the relay verifies the signature against the user named in the call
  for:
  - evidence-1
  - what
- id: relay-ecrecover
  source: '0xd14cb56763ef92a17d1d26303acb35683ac467d8'
  file: NativeMetaTransaction.sol
  lines:
  - 89
  - 105
  has: signer == ecrecover(
  says: the check is a plain ECDSA recovery compared with that user; there is no ERC-1271 branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay-append
  source: '0xd14cb56763ef92a17d1d26303acb35683ac467d8'
  file: NativeMetaTransaction.sol
  lines:
  - 61
  - 64
  has: abi.encodePacked(functionSignature, userAddress)
  says: the relay re-calls the token itself with the user's address appended to the calldata
  for:
  - notes
- id: sender-override
  source: '0xd14cb56763ef92a17d1d26303acb35683ac467d8'
  file: CryptopiaEarlyAccessToken.sol
  lines:
  - 166
  - 169
  has: return ContextMixin.msgSender();
  says: the token resolves every authorization through the relay-aware sender helper
  for:
  - evidence-2
  - what
- id: sender-direct
  source: '0xd14cb56763ef92a17d1d26303acb35683ac467d8'
  file: ContentMixin.sol
  lines:
  - 10
  - 23
  has: sender = payable(msg.sender);
  says: 'a caller other than the token itself is taken as the sender: a direct call acts as its own sender'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-direct
  source: '0xd14cb56763ef92a17d1d26303acb35683ac467d8'
  file: ERC721.sol
  lines:
  - 155
  - 159
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: transfers authorize the resolved sender, which a direct call fills with the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-direct
  source: '0xd14cb56763ef92a17d1d26303acb35683ac467d8'
  file: ERC721.sol
  lines:
  - 111
  - 121
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender())
  says: approvals authorize the resolved sender, which a direct call fills with the caller
  for:
  - action
  - evidence-2
  - what
- id: setapproval
  source: '0xd14cb56763ef92a17d1d26303acb35683ac467d8'
  file: ERC721.sol
  lines:
  - 135
  - 140
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setting an operator for all tokens authorizes the resolved sender
  for:
  - notes
- id: mint
  source: '0xd14cb56763ef92a17d1d26303acb35683ac467d8'
  file: CryptopiaEarlyAccessToken.sol
  line: 137
  has: function mintTo(address _to, uint _referrer, uint8 _faction) public override onlyOwner onlyWhenInitialized
  says: minting is reserved to the owner
  for:
  - notes
- id: no-erc1271
  selector: '0xd14cb56763ef92a17d1d26303acb35683ac467d8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through the final ERC-1271 interface
  for:
  - notes
- id: no-erc1271-legacy
  selector: '0xd14cb56763ef92a17d1d26303acb35683ac467d8'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - notes
- id: supply
  call: '0xd14cb56763ef92a17d1d26303acb35683ac467d8'
  fn: totalSupply()(uint256)
  is: 1822
  says: 1,822 of the early-access tokens exist at the block
  for:
  - evidence-3
  - what
  - whose
- id: self-balance
  call: '0xd14cb56763ef92a17d1d26303acb35683ac467d8'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd14cb56763ef92a17d1d26303acb35683ac467d8'
  is: 0
  says: the token contract itself holds none of them
  for:
  - evidence-3
  - what
  - whose
- id: admin-balance
  call: '0xd14cb56763ef92a17d1d26303acb35683ac467d8'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbd8647603ff6d7cf67187c3518472bd44cf3d037'
  is: 0
  says: the admin owns none of the tokens
  for:
  - whose
- id: domain
  call: '0xd14cb56763ef92a17d1d26303acb35683ac467d8'
  fn: getDomainSeperator()(bytes32)
  is: '0xca4b3965b343c107ba93f92f65c9651ad22f78c7c2d94315599bd44f88002f8d'
  says: 'the relay''s signing domain is set: the contract was initialized'
  for:
  - notes
- id: owner-call
  call: '0xd14cb56763ef92a17d1d26303acb35683ac467d8'
  fn: owner()(address)
  is: '0xbd8647603ff6d7cf67187c3518472bd44cf3d037'
  says: the address that owns the contract and can mint
  for:
  - notes
- id: holder-1
  call: '0xd14cb56763ef92a17d1d26303acb35683ac467d8'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0x994a3a503d5c87edc5b661ff5645d55c34d752de'
  says: one of the tokens is held by an outside address
  for:
  - whose
- id: holder-1-code
  code: '0x994a3a503d5c87edc5b661ff5645d55c34d752de'
  is: empty
  says: that holder is an account with no code today
  for:
  - notes
- id: holder-2
  call: '0xd14cb56763ef92a17d1d26303acb35683ac467d8'
  fn: ownerOf(uint256)(address)
  args:
  - 2
  is: '0x00e27624a028ff6d7e1929652a241e2f6a890296'
  says: another of the tokens is held by an outside address
  for:
  - whose
- id: holder-2-balance
  call: '0xd14cb56763ef92a17d1d26303acb35683ac467d8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x00e27624a028ff6d7e1929652a241e2f6a890296'
  is: 644
  says: that holder owns 644 of the 1,822 tokens
  for:
  - notes
- id: holder-2-code
  code: '0x00e27624a028ff6d7e1929652a241e2f6a890296'
  is: contract
  says: that holder is a contract
  for:
  - notes
- id: valid-sig
  call: '0xd14cb56763ef92a17d1d26303acb35683ac467d8'
  data: '0x0c53c51c0000000000000000000000005a776c128d032328278f1c039faae038849fb1ad00000000000000000000000000000000000000000000000000000000000000a053df6e23f44b2c4b137e918a904c09fd124270f70d592083292c0743c588930e15ecdf3acac505e94b3a87e004ed01d035ed8bd49493c692186b6003655c4a8a000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000406fdde0300000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000dEaD0'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001643727970746f706961204561726c792d41636365737300000000000000000000'
  says: a permit signed off chain with a fresh holder key over the contract's own domain succeeds when an unrelated
    address submits it
  for:
  - what
- id: erc1271-absent
  call: '0xd14cb56763ef92a17d1d26303acb35683ac467d8'
  data: '0x1626ba7edd5f4a40891243106ad927058f4519a6fd2037f7356b0a02219316326a4f20250000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000003c19457468657265756d205369676e6564204d6573736167653a0a3332dd5f4a40891243106ad927058f4519a6fd2037f7356b0a02219316326a4f202500000000'
  reverts: true
  says: 'calling ERC-1271 isValidSignature on the contract reverts: the code has no contract-wallet path'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d14cb567, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-102, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Cryptopia Early-Access token: holders transfer or approve through a relayer presenting their ECDSA
    signature, or call the token directly. INFORMATIONAL PQ-19 migration notice: a holder whose account takes real
    code loses the relayed path only, an EIP-7702 delegation keeps it working and direct calls stay open, and the
    contract holds none of its 1,822 tokens (fix: transfer directly or keep the delegation). Corrections per the
    lead''s ruling in PR #2756: added the attempts as checks — valid-sig (a relayed meta-transaction calling name()
    succeeds at block 26438999) and erc1271-absent (an ERC-1271 isValidSignature call reverts) — wired into what[0]
    and what[1]. Refuter agreed on every part.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The source checks trace the relay end to end: verify is a plain ECDSA recovery against the user named in the call, the token resolves the sender through the relay-aware helper, and direct transfers and approvals authorize the caller. The two new checks execute both sides: a relayed meta-transaction calling name() succeeds from an unrelated sender and the ERC-1271 isValidSignature call reverts. Supply (1,822 tokens), the zero self-balance and the admin's zero balance are read at the block; header facts re-read clean."
  claims: "83973654f224271b9f5b8feb722439e77c74259370910c0d1dcb6da02189483f"
related: []
---

## What happens

Holders transfer or approve through a relayer presenting their ECDSA signature, or by calling the token directly. A holder whose account takes real code loses the relayed path; an EIP-7702 delegation keeps working and direct calls stay open. The contract itself holds none of its 1,822 tokens.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xd14cb56763ef92a17d1d26303acb35683ac467d8#code) relays a call only when ECDSA recovers the user named in it.
- [Transfers and approvals](https://etherscan.io/address/0xd14cb56763ef92a17d1d26303acb35683ac467d8#code) also accept the caller directly, with no signature.
- [The token](https://etherscan.io/address/0xd14cb56763ef92a17d1d26303acb35683ac467d8#readContract) has 1,822 tokens in supply and its own balance is zero.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) takes the user's address, the target function's calldata and (v, r, s). It requires verify (lines 46-49), which (lines 89-105) requires the user address to be non-zero and equal to a plain ecrecover over the EIP-712 digest built from the stored domain separator, the user's nonce, address and function signature; nothing asks the account through ERC-1271. The relay then calls the token itself with the calldata and the user's address appended (lines 61-63). _msgSender() (CryptopiaEarlyAccessToken.sol, lines 166-169) returns that appended address through ContextMixin (ContentMixin.sol, lines 10-23) when the caller is the token, and the caller itself otherwise. Transfers and approvals authorize that resolved sender (ERC721.sol, lines 116, 138, 158), so a holder can act by calling the token directly from its own account as well as through the relay. Under EIP-8151 ecrecover returns nothing for an account with real code, so verify fails for such holders and the relay reverts with "Signer and signature do not match"; an EIP-7702 delegation still recovers, and a direct call still passes the same checks. At block 26,438,999 the signing domain is set, so the relay is initialized and open; 1,822 tokens exist, the contract holds none and the admin owns none; outside addresses hold the tokens, one of them a contract holding 644. Minting is owner-only (line 137) and the owner is 0xbd8647603ff6d7cf67187c3518472bd44cf3d037.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: the runtime code holds neither ERC-1271 selector.
- Ruled out: a failure with nobody migrating: the recovery is a plain ecrecover call with no fixed gas amount, so nothing fails until a holder migrates.
- Ruled out: a signature checked after the fact: the relay verifies and executes in the same call and stores nothing to check later, so this is not a rechecked signature.
- Ruled out: an unused implementation or a proxy: the address is its own contract, the signing domain was set through initialize, and the address was called within the last 90 days.
- Ruled out: a second signed path: the source's only recovery is the relay's; the marketplace proxy whitelist in isApprovedForAll reads a stored registry mapping, not a signature.
- Ruled out: a transaction that fails only on its sender's gas limit: the study's record holds no replay of this code's transactions.
- Ruled out: the other address running this code: this card's facts and state reads are this address's own; the copy is judged as its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
