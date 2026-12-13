---
id: wrappedzano-db85f668-minter-key
format: 2
title: Wrapped Zano mints from one owner EOA a quantum attacker could forge
status: confirmed
severity: LOW
justification: One owner key mints without a cap; that key can hand ownership to a post-quantum account in one call, a setting.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xdb85f6685950e285b1e611037bebe5b34e2b7d78"
  name: "WrappedZano"
  project: zano
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdb85f6685950e285b1e611037bebe5b34e2b7d78#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x206c52b78141498e74ff074301ea90888c40c178"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Transfer ownership to a contract or account a quantum computer cannot forge, so the mint no longer rests on one ECDSA key.
evidence_level: source
primitive: ecrecover
checks:
- id: mint-owner
  source: '0xdb85f6685950e285b1e611037bebe5b34e2b7d78'
  file: contracts/3_Ballot.sol
  lines: [13, 15]
  has: function mint(address to, uint256 amount) public onlyOwner {
  says: mint is limited to the owner
  for: [what, justification, evidence-1]
- id: mint-body
  source: '0xdb85f6685950e285b1e611037bebe5b34e2b7d78'
  file: contracts/3_Ballot.sol
  line: 14
  has: _mint(to, amount);
  says: the body of mint is one _mint call, with no cap, pause or end flag
  for: [what, justification, evidence-1]
- id: only-owner
  source: '0xdb85f6685950e285b1e611037bebe5b34e2b7d78'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 42
  has: require(owner() == _msgSender()
  says: onlyOwner compares the caller with the stored owner and checks no signature itself
  for: [what, justification, notes]
- id: transfer-ownership
  source: '0xdb85f6685950e285b1e611037bebe5b34e2b7d78'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines: [61, 64]
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner alone can name any new owner, a contract included, with one call
  for: [what, justification, action, evidence-1]
- id: owner
  call: '0xdb85f6685950e285b1e611037bebe5b34e2b7d78'
  fn: owner()(address)
  is: '0x206c52b78141498e74ff074301ea90888c40c178'
  says: the owner is 0x206c52b78141498e74ff074301ea90888c40c178, so ownership is not renounced and mint is open
  for: [what, justification, evidence-2, action, project]
- id: owner-eoa
  code: '0x206c52b78141498e74ff074301ea90888c40c178'
  is: empty
  says: the owner has no code
  for: [what, justification, evidence-2]
- id: owner-nonce
  nonce: '0x206c52b78141498e74ff074301ea90888c40c178'
  min: 1
  says: the owner has sent transactions, so its public key is on chain
  for: [what, evidence-2]
- id: supply
  call: '0xdb85f6685950e285b1e611037bebe5b34e2b7d78'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000'
  says: 1,000,000 WZANO are outstanding
  for: [evidence-3, what]
- id: name
  call: '0xdb85f6685950e285b1e611037bebe5b34e2b7d78'
  fn: name()(string)
  is: 'Wrapped Zano'
  says: the token's on-chain name is Wrapped Zano
  for: [project]
- id: team-address
  ref: 'https://github.com/hyle-team/zano/blob/d49f34aa8d7978586990aa83922df0f567a8ae3b/README.md#L187'
  says: the Zano team's own repository gives the owner address as the project's ETH address
  for: [project]
- id: no-impl
  storage: '0xdb85f6685950e285b1e611037bebe5b34e2b7d78'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for: [upgradeable, notes]
- id: no-upgrade
  selector: '0xdb85f6685950e285b1e611037bebe5b34e2b7d78'
  fn: upgradeTo(address)
  absent: true
  says: the token has no upgradeTo function
  for: [upgradeable, notes]
sources:
- who: "skylenet:T-01a26390-9365-75ba-89e4-13210dced431, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a2645d-81c3-725d-a24c-f8d2f90d018c, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint is onlyOwner with a bare _mint (3_Ballot.sol 13-15); owner() is a code-less account with nonce 1353; transferOwnership (Ownable.sol 61-64) moves it; no cap or flag in the source"
  claims: "89d6c4e006421dfe9b1fbacb22d4d08760a21d9a49e76bff216cd60afb81ee0a"
related: []
---

## What happens

Wrapped Zano mints only for its owner, a plain account whose key has signed on chain. A quantum attacker who derives that key mints WZANO without limit and dilutes every holder. The mint is open today. The owner can hand ownership to a post-quantum account with one call.

## Evidence

- [mint](https://etherscan.io/address/0xdb85f6685950e285b1e611037bebe5b34e2b7d78#code) is owner-only and has no supply cap; transferOwnership in the same code lets the owner name any new owner.
- [The owner](https://etherscan.io/address/0x206c52b78141498e74ff074301ea90888c40c178) is an account with no code that has sent transactions, so its public key is on chain.
- [WZANO](https://etherscan.io/token/0xdb85f6685950e285b1e611037bebe5b34e2b7d78) has 1,000,000 tokens outstanding.

## Reviewer notes

### Mechanism

Wrapped Zano is a plain ERC20 at 0xdb85f668 (contracts/3_Ballot.sol, 16 lines: ERC20, ERC20Burnable, Ownable). The constructor mints 10,000 to the deployer (line 10). mint(to, amount) (lines 13-15) is onlyOwner and only calls _mint: no cap, no pause, no end flag. onlyOwner (Ownable.sol line 42) compares the caller with the stored owner; the token recovers no signature itself, so the key at stake is the one that signs the owner's transactions. owner() at the block is 0x206c52b7, an account with no code and a nonzero nonce, so its public key is on chain. The mint is live: ownership is not renounced and nothing else gates it.

The token is not a proxy and has no upgrade function, but it does not need one: transferOwnership (Ownable.sol lines 61-64) lets the owner name any new owner, a contract included, and renounceOwnership (lines 53-55) ends minting for good. Moving ownership to another plain ECDSA account does not end the exposure; moving it to a contract or account with post-quantum authorisation does, and the token and its holders stay where they are.

Rated LOW (exposure rubric, step 3): one operator changes a setting. The bridge cards rated MEDIUM recover an ECDSA signature in their own code, which a contract owner cannot produce, so they need a new deployment; this token only reads the caller.

### Checks

- Header facts read at block 26,590,000: no proxy, no upgrade function, owner 0x206c52b7, name WrappedZano.
- Ruled out: a contract owner. owner() answers 0x206c52b7 and eth_getCode there is empty at the block (no EIP-7702 delegation either).
- Ruled out: a cap or a closed mint. The 16-line source has no cap and no finish flag; totalSupply is 1,000,000.
- Ruled out: another minter. _mint is reached only from the constructor and mint; ERC20Burnable adds burn and burnFrom only.
- The team: the token names itself Wrapped Zano, and the Zano team's repository (hyle-team/zano, README.md line 187 at commit d49f34aa) gives 0x206c52b7, the token's owner, as the project's ETH address.
- value.usd is the scaffold's read of ETH and priced tokens at the token's own address; other tokens were not read, and the supply is not counted as funds held.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26,590,000; judgment written from the verified source, the owner call, and the supply.
- 2026-12-11: checked for #1838 by casparschwa:T-01a2645d-81c3-725d-a24c-f8d2f90d018c (Claude). Re-rated MEDIUM to LOW by step 3: the entry said a new deployment was needed, but transferOwnership (Ownable.sol line 61) is a setting one operator changes. Team backed by its repository; owner nonce and value.whose added; the market-value question dropped (value does not change a rating).
- 2026-12-11: the lead ruled on #1838 that the single-key minters are LOW by step 3 (one known operator changes a setting).
