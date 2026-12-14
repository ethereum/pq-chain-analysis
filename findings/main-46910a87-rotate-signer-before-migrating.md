---
id: main-46910a87-rotate-signer-before-migrating
format: 2
title: Teddy Bear Squad presale mints stop if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the presale signer moves its account to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x46910a877d3b3a34f6c95bc3f202a0e8a02a72cf'
  name: Main
  code: verified
  code_url: https://etherscan.io/address/0x46910a877d3b3a34f6c95bc3f202a0e8a02a72cf#code
  copies: 2
  family: a8b4b866a637607f8d96165b97a96f61
  upgradeable: 'no'
  admin: '0x42327ed1d94ba956cf82842b28e4f0262cc0d36c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the presale signer with setSigner before moving that signer's account to real code.
evidence_level: source
checks:
- id: nft
  source: '0x46910a877d3b3a34f6c95bc3f202a0e8a02a72cf'
  file: contracts/Main.sol
  line: 113
  has: ERC721Sequencial("Teddy Bear Squad", "TBS")
  says: the collection is the ERC-721 Teddy Bear Squad
  for:
  - what
- id: presale
  source: '0x46910a877d3b3a34f6c95bc3f202a0e8a02a72cf'
  file: contracts/Main.sol
  line: 158
  has: checkHash(_hash, _signature, _SIGNER),
  says: the presale mint checks the allowlist signature against the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x46910a877d3b3a34f6c95bc3f202a0e8a02a72cf'
  file: contracts/Main.sol
  line: 233
  has: return _hash.recover(signature) == _account;
  says: the recovered address is compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x46910a877d3b3a34f6c95bc3f202a0e8a02a72cf'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 173
  - 176
  has: if (signer == address(0)) {
  says: a recovery that returns no address is an error, not a valid signer
  for:
  - what
- id: throw
  source: '0x46910a877d3b3a34f6c95bc3f202a0e8a02a72cf'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: that error reverts the call that recovers the signature
  for:
  - what
- id: setter
  source: '0x46910a877d3b3a34f6c95bc3f202a0e8a02a72cf'
  file: contracts/Main.sol
  lines:
  - 263
  - 265
  has: function setSigner(address _address) external onlyOwner {
  says: the owner can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-slot
  storage: '0x46910a877d3b3a34f6c95bc3f202a0e8a02a72cf'
  slot: '0x16'
  is: '0x00000000000000000000000042327ed1d94ba956cf82842b28e4f0262cc0d36c'
  says: the stored presale signer is the owner's own account
  for:
  - action
  - evidence-2
  - justification
- id: signer-live
  call: '0x46910a877d3b3a34f6c95bc3f202a0e8a02a72cf'
  fn: presalePurchase(uint256,bytes32,bytes)()
  args:
  - 0
  - '0x54f97c046871ee18e0e321e4ab76a26630956346e1666bbd99dd183ab2a6cf76'
  - '0xc1e43a4837c2769e2e5447197366f1f274fb1cf2889f9755bfb1367b96183ac52ca5e8d6eadeb04c8c2b364ba962b8abec306d6bd58383c48797b5a8a436341e1c'
  from: '0x0000000000000000000000000000000000000000'
  override:
    '0x46910a877d3b3a34f6c95bc3f202a0e8a02a72cf':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000008': '0x00000000000000000000000042327ed1d94ba956cf82842b28e4f0262cc0d36c'
        '0x0000000000000000000000000000000000000000000000000000000000000016': '0x000000000000000000000000d92d6e1886cda776b076cf0f582608f3accdfc6f'
  is: 0x
  says: with the pause lifted and a key in the signer slot, that key's signature passes the presale check
  for:
  - evidence-1
  - what
- id: owner
  call: '0x46910a877d3b3a34f6c95bc3f202a0e8a02a72cf'
  fn: owner()(address)
  is: '0x42327ed1d94ba956cf82842b28e4f0262cc0d36c'
  says: the owner that can replace the signer and unpause the sale
  for:
  - action
  - evidence-2
- id: ownercode
  code: '0x42327ed1d94ba956cf82842b28e4f0262cc0d36c'
  is: empty
  says: the signer account has no code, so its signature works today
  for:
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x42327ed1d94ba956cf82842b28e4f0262cc0d36c'
  min: 1
  says: the signer key has sent transactions, so it is in use
  for:
  - notes
- id: paused
  call: '0x46910a877d3b3a34f6c95bc3f202a0e8a02a72cf'
  fn: paused()(bool)
  is: true
  says: the sale is paused at the block
  for:
  - evidence-3
  - what
- id: setpaused
  source: '0x46910a877d3b3a34f6c95bc3f202a0e8a02a72cf'
  file: contracts/Main.sol
  lines:
  - 286
  - 288
  has: function setPaused(bool _state) external onlyOwner {
  says: the owner can pause and unpause the sale
  for:
  - evidence-3
  - what
- id: supply
  call: '0x46910a877d3b3a34f6c95bc3f202a0e8a02a72cf'
  fn: totalSupply()(uint256)
  is: 125
  says: 125 tokens are minted
  for:
  - evidence-3
- id: cap
  call: '0x46910a877d3b3a34f6c95bc3f202a0e8a02a72cf'
  fn: PUBLIC_SUPPLY()(uint128)
  is: 9851
  says: the mint stops at a public supply of 9,851
  for:
  - evidence-3
- id: no1271
  bytecode: '0x46910a877d3b3a34f6c95bc3f202a0e8a02a72cf'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: public-mint
  source: '0x46910a877d3b3a34f6c95bc3f202a0e8a02a72cf'
  file: contracts/Main.sol
  line: 140
  has: require(_quantity * PUBLIC_PRICE <= msg.value, "Not enough minerals");
  says: the public mint is a paid mint at the public price
  for:
  - notes
- id: meta-selfcall
  source: '0x46910a877d3b3a34f6c95bc3f202a0e8a02a72cf'
  file: contracts/common/NativeMetaTransaction.sol
  lines:
  - 62
  - 64
  has: address(this).call(
  says: the relayed meta-transaction call is a call from the contract to itself
  for:
  - notes
- id: context
  source: '0x46910a877d3b3a34f6c95bc3f202a0e8a02a72cf'
  file: '@openzeppelin/contracts/utils/Context.sol'
  lines:
  - 17
  - 19
  has: return msg.sender;
  says: the caller the contract acts for is msg.sender, not the relayed user
  for:
  - notes
- id: tx2022
  tx: '0x5becec6d3adebe4ab4f7dfabe6556aac880f36d13850e2f0362d2206ff81e244'
  to: '0x46910a877d3b3a34f6c95bc3f202a0e8a02a72cf'
  ok: true
  says: a 2022 transaction to this contract succeeded
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-46910a87, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The Teddy Bear Squad presale mint recovers the signer with ECDSA and compares it with the key in
    storage slot 0x16, now the owner''s own codeless account; setSigner is owner-only and the owner is a live EOA.
    INFORMATIONAL, PQ-17: nothing fails unless that account takes real code, and the owner can replace it first.
    The sale is paused with 125 of 9,851 minted and the owner can unpause, so the path is dormant rather than closed.
    The meta-transaction relay is not a second path: it makes the contract the caller and its _msgSender is plain
    msg.sender, so a relayed presale still needs the signer''s signature. Refuter agreed.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The presale mint compares the recovered signer with the key in slot 0x16, which setSigner replaces for the owner; the sale is paused and the owner can unpause. PQ-17 and INFORMATIONAL fit; the meta-transaction relay is not a second path, which the card states."
  claims: "92ab30989bfbe7e7a29c67d70cf32ed8d8e08397f1f3bce718e73a3ee88b3bfe"
related: []
---

## What happens

Teddy Bear Squad is an NFT collection; its presale mint needs a signature from one stored signer key the owner can replace. If that key's account takes real code, presale mints fail until a new key is set; an EIP-7702 delegation still works. The sale is paused now; the owner can unpause it.

## Evidence

- The [verified source](https://etherscan.io/address/0x46910a877d3b3a34f6c95bc3f202a0e8a02a72cf#code) compares the presale signature's recovery with one stored signer; no ERC-1271 path exists for that key.
- The signer is the [owner's own account](https://etherscan.io/address/0x42327ed1d94ba956cf82842b28e4f0262cc0d36c), which has no code; setSigner lets it replace the key.
- The [contract](https://etherscan.io/address/0x46910a877d3b3a34f6c95bc3f202a0e8a02a72cf) is paused and has minted 125 of its 9,851 mint cap, so the owner can restart the sale.

## Reviewer notes

### Mechanism

presalePurchase (Main.sol 151-169) requires block.timestamp >= presaleStartTime and whenNotPaused, then calls checkHash(_hash, _signature, _SIGNER) at line 158. checkHash (224-234) rebuilds the hash from address(this) and msg.sender and returns _hash.recover(signature) == _SIGNER at line 233, through OpenZeppelin ECDSA.recover, which treats a recovery that returns nothing as an error (ECDSA.sol 173-176) and reverts (line 27). setSigner (263-265) writes _SIGNER and is onlyOwner; owner() is 0x42327eD1d94BA956cf82842B28e4f0262cC0d36c, an account with no code and 449 transactions, and storage slot 0x16, the one the presale check reads, holds that address. The mint is paused at the block (paused() is true) and 125 of the 9,851 mint cap are used; setPaused (286-288) is onlyOwner, so the owner can reopen it. The other recovery, executeMetaTransaction (NativeMetaTransaction 34-68), compares the recovered address with its own userAddress argument and then calls address(this); the contract never calls its ContextMixin.msgSender helper, so that relay does not act as the user and is not a stored-key path.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with real code: the runtime code has no 1626ba7e selector and checkHash only calls ECDSA.recover, so that account is never asked.
- Ruled out: a fixed signer: setSigner is onlyOwner and replaces it, and the owner is a live account without code, so the key holder can rotate.
- Ruled out: a closed path: the sale is paused, not over - setPaused is onlyOwner, the presale start time has passed and 125 of 9,851 are minted.
- Ruled out: a meta-transaction shortcut: executeMetaTransaction compares against its userAddress argument and its inner call is a self-call; _msgSender is OpenZeppelin Context's msg.sender, so no user acts through it.
- Ruled out: a direct twin of the signed act: the public purchase (126-149) is a paid mint at the higher public price without a signature, a different act from the allowlist presale.
- Ruled out: the second address that runs this code is its own row; this card's facts and state are this address's own.
- Ruled out: the study's traces record 387 recoveries of the signer in blocks 14,062,741 to 14,068,862; the 2022 transaction 0x5becec6d3adebe4ab4f7dfabe6556aac880f36d13850e2f0362d2206ff81e244 is a presale purchase whose signature recovers the signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
