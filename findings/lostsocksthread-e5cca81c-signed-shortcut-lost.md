---
id: lostsocksthread-e5cca81c-signed-shortcut-lost
format: 2
title: THREAD holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe5cca81c690f074ce15baf317f464b9f99cb29f4'
  name: LostSocksThread
  code: verified
  code_url: https://etherscan.io/address/0xbb4189d5e4e57cb7706d2a816679a6bf71e624ea#code
  proxy_of: '0xbb4189d5e4e57cb7706d2a816679a6bf71e624ea'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2240f30d0c5d3b727ac97e5709f0f2a0f7f67380'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell THREAD holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: source
checks:
- id: recover
  source: '0xbb4189d5e4e57cb7706d2a816679a6bf71e624ea'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 62
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0xbb4189d5e4e57cb7706d2a816679a6bf71e624ea'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  lines:
  - 63
  - 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit reverts unless the recovered address is the holder, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xbb4189d5e4e57cb7706d2a816679a6bf71e624ea'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library calls the ecrecover precompile
  for:
  - notes
- id: approve
  source: '0xbb4189d5e4e57cb7706d2a816679a6bf71e624ea'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 143
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-body
  source: '0xbb4189d5e4e57cb7706d2a816679a6bf71e624ea'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 315
  - 325
  has: _allowances[owner][spender] = amount;
  says: _approve writes the allowance with no pause check
  for:
  - evidence-2
  - what
- id: pause-scope
  source: '0xbb4189d5e4e57cb7706d2a816679a6bf71e624ea'
  file: contracts/LostSocksThread.sol
  lines:
  - 75
  - 81
  has: ) internal override whenNotPaused {
  says: the pause gates only token movements through _beforeTokenTransfer
  for:
  - what
- id: paused
  call: '0xe5cca81c690f074ce15baf317f464b9f99cb29f4'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - evidence-3
  - what
- id: supply
  call: '0xe5cca81c690f074ce15baf317f464b9f99cb29f4'
  fn: totalSupply()(uint256)
  is: '7582319374652777777777582'
  says: 7,582,319.37 THREAD (18 decimals) exist at the block
  for:
  - evidence-3
  - what
- id: no-1271
  bytecode: '0xbb4189d5e4e57cb7706d2a816679a6bf71e624ea'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbb4189d5e4e57cb7706d2a816679a6bf71e624ea'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: owner
  call: '0xe5cca81c690f074ce15baf317f464b9f99cb29f4'
  fn: owner()(address)
  is: '0x97E1D942f2fFED01FD123d4F3FceB017A7BAfE16'
  says: the token's owner at the block
  for:
  - notes
- id: admin-owner
  call: '0x2240f30d0c5d3b727ac97e5709f0f2a0f7f67380'
  fn: owner()(address)
  is: '0x97E1D942f2fFED01FD123d4F3FceB017A7BAfE16'
  says: the same account owns the ProxyAdmin that can upgrade the proxy
  for:
  - notes
- id: owner-live
  nonce: '0x97e1d942f2ffed01fd123d4f3fceb017a7bafe16'
  is: 118
  says: the owner account has sent 118 transactions
  for:
  - notes
- id: self-bal
  call: '0xe5cca81c690f074ce15baf317f464b9f99cb29f4'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe5cca81c690f074ce15baf317f464b9f99cb29f4'
  is: '0'
  says: the proxy holds none of its own token
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe5cca81c690f074ce15baf317f464b9f99cb29f4'
  is: '0'
  says: the proxy holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-e5cca81c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: LostSocksThread (THREAD) proxy: permit checks only an ECDSA signature against the holder, no ERC-1271;
    a holder whose account takes real code loses permit and keeps approve. INFORMATIONAL PQ-19; live (the pause
    blocks only transfers). Refuter agreed; no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA and requires signer == owner (draft-ERC20PermitUpgradeable.sol:62-63), approve sets the same allowance directly; pause gates only transfers, paused() false"
  claims: "682c9d1dce606c173c47a81f87b9fae243fa0fc21954b514892ecdfb6860fcec"
related: []
---

## What happens

Lost Socks Thread (THREAD) lets a holder approve a spender by an ECDSA-signed permit or by a direct approve call; permit is live at the block, and the owner's pause stops transfers, not approvals. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xbb4189d5e4e57cb7706d2a816679a6bf71e624ea#code) recovers the signer with ECDSA and requires it to be the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xbb4189d5e4e57cb7706d2a816679a6bf71e624ea#code) sets the caller's own allowance without a signature.
- [The token](https://etherscan.io/address/0xe5cca81c690f074ce15baf317f464b9f99cb29f4) has 7,582,319.37 THREAD in supply and is not paused.

## Reviewer notes

### Mechanism

The proxy runs LostSocksThread, an OpenZeppelin ERC20PermitUpgradeable token. permit (draft-ERC20PermitUpgradeable.sol, lines 56-65) checks the deadline, recovers the EIP-712 signer with ECDSAUpgradeable.recover (line 62, which calls ecrecover) and requires it to equal the holder (line 63) before _approve. approve (ERC20Upgradeable.sol, lines 141-143) sets the caller's own allowance through the same _approve (lines 315-325), which has no pause check. The owner's togglePaused only gates _beforeTokenTransfer (LostSocksThread.sol, line 79), so transfers, mints and burns stop while permit and approve still run; paused() is false at the block. Under EIP-8151 the recovery returns no address for an account with real code, so such a holder's permit is refused; a delegated account still recovers. The owner EOA 0x97e1..fe16 (also the ProxyAdmin's owner) could upgrade the implementation to add an ERC-1271 path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the implementation's code, and permit's source has no such branch.
- Ruled out: another signed function: no function in the source recovers a signature except permit.
- Ruled out: an unused address: the proxy has 7,582,319.37 THREAD in supply and an owner that has sent 118 transactions.
- Ruled out: anything held here: the proxy holds 0 ETH and 0 of its own token; Etherscan's token, NFT and ERC-1155 transfer lists show nothing received up to the block (a lead, not claimed on the card).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
