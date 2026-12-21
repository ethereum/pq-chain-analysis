---
id: gamediseasestaking-fdfb89e3-rotate-signer-before-migrating
format: 2
title: 'Game Disease staking: replace the exit signer before its account takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the voucher signer's account takes real code; the owner can store a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfdfb89e3205dfc9bba1d0f4644f0f5cd6e54a1bf'
  name: GameDiseaseStaking
  project: game-disease
  code: verified
  code_url: https://etherscan.io/address/0x77b4b166b4b94257e27d93cb2ba56157a662acfa#code
  proxy_of: '0x77b4b166b4b94257e27d93cb2ba56157a662acfa'
  copies: 1
  upgradeable: 'yes'
  admin: '0xeb334a9ed800024889989eb4fbe1e16f4474dcab'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Move exit-voucher signing to a fresh key and store it with setSigner before the current voucher key's account
  takes real code.
evidence_level: source
checks:
- id: name-src
  source: '0x77b4b166b4b94257e27d93cb2ba56157a662acfa'
  file: contracts/ERC721/GameDiseaseStaking.sol
  line: 62
  has: contract GameDiseaseStaking is
  says: the verified source of the code this proxy runs names this contract GameDiseaseStaking
  for:
  - notes
- id: stake-src
  source: '0x77b4b166b4b94257e27d93cb2ba56157a662acfa'
  file: contracts/ERC721/GameDiseaseStaking.sol
  lines:
  - 136
  - 140
  has: msg.sender, address(this), tokenIds[i]
  says: staking pulls each NFT from the holder's own address into this contract
  for:
  - what
  - whose
- id: exit-gate
  source: '0x77b4b166b4b94257e27d93cb2ba56157a662acfa'
  file: contracts/ERC721/GameDiseaseStaking.sol
  lines:
  - 155
  - 160
  has: getMessageSigner(nonce, signature, tokenIds, date, collection)
  says: expend pays out only when the recovered voucher signer is stored as a signer
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x77b4b166b4b94257e27d93cb2ba56157a662acfa'
  file: contracts/ERC721/GameDiseaseStaking.sol
  lines:
  - 193
  - 208
  has: return ecrecover(signedHash, v, r, s);
  says: the voucher is recovered with ECDSA and the result matched against the stored signer set
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x77b4b166b4b94257e27d93cb2ba56157a662acfa'
  file: contracts/ERC721/GameDiseaseStaking.sol
  lines:
  - 115
  - 117
  has: function setSigner(address signer, bool status) public onlyOwner
  says: setSigner, callable only by the owner, adds or removes a signer
  for:
  - action
  - evidence-1
  - justification
- id: upgrade
  source: '0x77b4b166b4b94257e27d93cb2ba56157a662acfa'
  file: contracts/ERC721/GameDiseaseStaking.sol
  lines:
  - 95
  - 99
  has: function _authorizeUpgrade(address newImplementation)
  says: changes to the code go through a UUPS upgrade that only the owner can authorize
  for:
  - notes
- id: exit-out
  source: '0x77b4b166b4b94257e27d93cb2ba56157a662acfa'
  file: contracts/ERC721/GameDiseaseStaking.sol
  lines:
  - 169
  - 173
  has: address(this), msg.sender, tokenIds[i]
  says: the exit returns the staked NFTs to the voucher holder's own address
  for:
  - whose
- id: no1271
  bytecode: '0x77b4b166b4b94257e27d93cb2ba56157a662acfa'
  has: 1626ba7e
  absent: true
  says: the code holds no final ERC-1271 isValidSignature selector (the shifted build included)
  for:
  - notes
- id: no1271-legacy
  bytecode: '0x77b4b166b4b94257e27d93cb2ba56157a662acfa'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: no1271-alt
  bytecode: '0x77b4b166b4b94257e27d93cb2ba56157a662acfa'
  has: 0b135d3f
  absent: true
  says: the alternate signature-acceptance selector is absent from the code
  for:
  - notes
- id: owner-call
  call: '0xfdfb89e3205dfc9bba1d0f4644f0f5cd6e54a1bf'
  fn: owner()(address)
  is: '0xEB334a9Ed800024889989Eb4fbe1e16F4474DcAb'
  says: the owner that can call setSigner
  for:
  - action
  - justification
  - what
- id: owner-eoa
  code: '0xeb334a9ed800024889989eb4fbe1e16f4474dcab'
  is: empty
  says: the owner is an account without code
  for:
  - action
- id: owner-nonce
  nonce: '0xeb334a9ed800024889989eb4fbe1e16f4474dcab'
  min: 474
  says: the owner has sent 474 transactions, so its key is live
  for:
  - action
- id: signer-stored
  storage: '0xfdfb89e3205dfc9bba1d0f4644f0f5cd6e54a1bf'
  slot: '0x5f6b5654ffbc2fef8925ac40afd6dd721b8bc9cc7e2adc9ff7bdaf1a81442dbb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the voucher key recovered from the recent exit transactions is still stored as a signer at the block
  for:
  - what
- id: zero-not-signer
  storage: '0xfdfb89e3205dfc9bba1d0f4644f0f5cd6e54a1bf'
  slot: '0x32796e36004994222362c2f9423d5e208bb848170964890784a8d59ed40f50af'
  is: 0
  says: signers[address(0)] (mapping at slot 254) is false, so an empty recovery is refused, not accepted
  for:
  - notes
- id: signer-eoa
  code: '0xcaf7e7385d8b82610d8dea0353d891022bee3e96'
  is: empty
  says: the voucher signer's account has no code at the block
  for:
  - notes
- id: signer-nonce
  nonce: '0xcaf7e7385d8b82610d8dea0353d891022bee3e96'
  is: 0
  says: the voucher signer has never sent a transaction; it is an offline signing key, presumed live
  for:
  - notes
- id: gd-name
  call: '0x6023da5c4ed130e73cd816ec931b562db2c346bb'
  fn: name()(string)
  is: GameDisease
  says: the first staked collection is the GameDisease NFT collection
  for:
  - evidence-3
  - project
- id: oga-name
  call: '0x1c903a2f35fb7c6dc1792daec11c033f8b222d5b'
  fn: name()(string)
  is: Game Disease Open Editions by Frenetik Void x Milton Sanz x Oxeegeno
  says: the second staked collection is a Game Disease open-editions collection
  for:
  - evidence-3
- id: ogb-name
  call: '0x83815c9d5790bddc2b83490d13412e6abb2bebbe'
  fn: name()(string)
  is: Game Disease by Frenetik Void x Milton Sanz x Oxeegeno
  says: the third staked collection is the Game Disease collection by the same artists
  for:
  - evidence-3
- id: gd-owner
  call: '0x6023da5c4ed130e73cd816ec931b562db2c346bb'
  fn: owner()(address)
  is: '0xEB334a9Ed800024889989Eb4fbe1e16F4474DcAb'
  says: the GameDisease collection's owner is the same wallet that owns this staking contract
  for:
  - project
- id: bal-gd
  call: '0x6023da5c4ed130e73cd816ec931b562db2c346bb'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfdfb89e3205dfc9bba1d0f4644f0f5cd6e54a1bf'
  is: '4924'
  says: the contract holds 4,924 GameDisease NFTs at the block
  for:
  - evidence-3
  - what
- id: bal-oga
  call: '0x1c903a2f35fb7c6dc1792daec11c033f8b222d5b'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfdfb89e3205dfc9bba1d0f4644f0f5cd6e54a1bf'
  is: '88'
  says: the contract holds 88 Game Disease open-editions NFTs at the block
  for:
  - evidence-3
  - what
- id: bal-ogb
  call: '0x83815c9d5790bddc2b83490d13412e6abb2bebbe'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfdfb89e3205dfc9bba1d0f4644f0f5cd6e54a1bf'
  is: '127'
  says: the contract holds 127 Game Disease NFTs at the block
  for:
  - evidence-3
  - what
- id: gone-90d
  logs: '0xfdfb89e3205dfc9bba1d0f4644f0f5cd6e54a1bf'
  topic: '0x791ea3bc28a8999c3c736a1e30c2c005b9ddc8e0ef1916607ecab3d1f378c52a'
  from: 25791000
  to: 26438999
  count: 114
  says: the signed exit returned 114 NFTs (one event per NFT returned) in the 90 days to the block, the last in
    block 26,191,693
  for:
  - evidence-2
- id: staked-90d
  logs: '0xfdfb89e3205dfc9bba1d0f4644f0f5cd6e54a1bf'
  topic: '0x77d28432809b8aa1c59e59a7faca4513c6ca00a84409d201d77590debcf71b05'
  from: 25791000
  to: 26438999
  count: 0
  says: 'nothing was staked in the 90 days to the block: the staking side is dormant, the exit side is not'
  for:
  - notes
- id: last-exit
  tx: '0x5a9e97979cb6df4c9366e15fcb74097ef88a59b19b6fd5ea5aff34968c09d572'
  to: '0xfdfb89e3205dfc9bba1d0f4644f0f5cd6e54a1bf'
  ok: true
  says: the last signed exit, in block 26,191,693, succeeded
  for:
  - evidence-2
- id: last-exit-events
  logs: '0xfdfb89e3205dfc9bba1d0f4644f0f5cd6e54a1bf'
  topic: '0x791ea3bc28a8999c3c736a1e30c2c005b9ddc8e0ef1916607ecab3d1f378c52a'
  from: 26191693
  to: 26191693
  count: 10
  says: the last exit transaction emitted 10 exit events, one per NFT it returned
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-fdfb89e3, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: the 114 is a count of Gone events, one per NFT returned, not of exit runs; the last
    run alone returned 10 of them (its receipt holds 10 Gone events from one expend call), so the signed exit ran
    at most 105 times in the 90 days to the block — the card should say the signed exit returned 114 NFTs in the
    90 days, the last run returning 10. (the card was edited after this answer)'
- who: reader-81, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: GameDisease staking proxy: verified implementation 0x77b4b166 (its own row was removed earlier as
    not in use) gates each NFT return behind a voucher (date, per-user nonce, msg.sender, tokenIds, collection hashed
    EIP-191) whose recovered signer must be in the owner-only stored set (signers, slot 254); no ERC-1271 selector
    in the code and the recovery forwards all gas. The stored voucher key 0xcaf7e738 recovered every exit in the
    90 days (114 NFTs returned, the last run returning 10), still stored, codeless, never sent a transaction; 5,139
    NFTs are escrowed (4,924 GameDisease, 88 and 127 in the other two collections), so whose is users. If that key''s
    account takes real code its vouchers stop verifying and the escrowed NFTs stay locked until the owner (live
    EOA, 474 txs) stores another signer or upgrades the UUPS code. A migration notice: PQ-17, INFORMATIONAL (the
    study''s LOW re-rated), funds-locked. Fix: move exit-voucher signing to a fresh key and store it with setSigner
    before the current key''s account takes code. Refuter disagreed on one sentence: 114 counted Gone events (one
    per NFT returned), not exit runs. I corrected the evidence and the check''s wording to ''returned 114 NFTs;
    the last run returned 10'' and re-submitted; the refuter confirmed every other part after independent re-verification.'
- who: "reader-81"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: expend gates each NFT return behind a voucher the code recovers with all-gas ecrecover and matches against the stored signer set (owner-only setSigner), no ERC-1271 path exists, the signer key is stored and live, and 5,139 escrowed NFTs (114 returned in the 90 days) would stay locked until the owner rotates."
  claims: "b6926f94fde179c5124963f6f853c3a9e6e64fd743c5b4643839bbb6d850abc2"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the voucher signer is a storage set the live owner rewrites by a direct onlyOwner setSigner that recovers no key (check setter; owner-call, owner-eoa, owner-nonce), so storing a fresh key is the fix; signers[address(0)] is false at the block (new check zero-not-signer), so a voucher key with code makes expend refuse, not accept, until the owner stores another signer. Read by #3445."
related: []
---

## What happens

Holders stake Game Disease NFTs here and get them back only through a voucher signed by a stored signer. If that signer's account takes real code, its vouchers stop verifying and the 5,139 staked NFTs cannot be withdrawn until the owner stores another signer; an EIP-7702 delegation keeps working.

## Evidence

- [expend](https://etherscan.io/address/0x77b4b166b4b94257e27d93cb2ba56157a662acfa#code) recovers each voucher with ECDSA and pays out only to a stored signer; setSigner, onlyOwner, writes that set.
- The signed exit returned 114 NFTs in the 90 days to the block; [the last run](https://etherscan.io/tx/0x5a9e97979cb6df4c9366e15fcb74097ef88a59b19b6fd5ea5aff34968c09d572) returned 10 of them.
- [GameDisease balanceOf](https://etherscan.io/address/0x6023da5c4ed130e73cd816ec931b562db2c346bb#readContract) reads 4,924 NFTs staked here at the block; the other two collections read 88 and 127.

## Reviewer notes

### Mechanism

expend (lines 144-175) requires the voucher's date not passed, an unused per-user nonce, and signers[getMessageSigner(...)] true (lines 155-160). getMessageSigner (lines 177-208) hashes (date, nonce, msg.sender, tokenIds, collection) with the EIP-191 prefix and returns ecrecover (line 207), a Solidity builtin that forwards all gas to the precompile. The recovered address is used only as a mapping key; the code never asks that account. setSigner (lines 115-117), onlyOwner, writes the set; the owner at the block is 0xEB334a9Ed800024889989Eb4fbe1e16F4474DcAb, an account without code with 474 transactions, and the same wallet owns the GameDisease collection. Changes to the code need the owner too (_authorizeUpgrade, lines 95-99, UUPS). The signers mapping sits at storage slot 254: the owner read back from slot 201 and the three collections from slots 251-253 fix the layout, and signers[0xcaf7e7385d8b82610d8dea0353d891022bee3e96] reads true at the block. That key recovered from every one of the 12 successful exit transactions in the 90 days to the block (recovered from their calldata), holds no code and has never sent a transaction, so it is the voucher key this notice is about. If its account takes real code, ecrecover returns nothing for its signatures, every voucher reverts with 'not a signer', and the 5,139 escrowed NFTs stay until the owner stores another signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or any ask of the signer's account: the recovered address is only a mapping key (lines 155-160); neither isValidSignature selector (final, legacy, or the shifted OpenZeppelin build) is in the code.
- Ruled out: a closed path: the signed exit emitted 114 events in the 90 days to the block, the last in block 26,191,693; nothing in the code disables it (the owner's pause flag is not wired to expend or stakeTokens).
- Ruled out: the same act without a signature: no other transfer out of the contract is in the verified source; only an owner upgrade could add one.
- Ruled out: a signature another party relied on before the on-chain check (the rechecked-signature issue): the voucher is checked in the same call that returns the NFTs, so nothing is delivered against it first.
- Ruled out: a fixed-gas or sender-gas-limit failure: the recovery is Solidity's ecrecover builtin, which forwards all gas, and the study lists no replay for this address.
- Ruled out: an unset or dead signer: the stored voucher key verifies at the block; its account has no code and has never sent a transaction.
- Ruled out: other copies of this code or contracts that depend on it: the dossier lists none.
- Ruled out: the wrong contract: the card describes the verified implementation behind this proxy; its source names this contract (line 62).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
