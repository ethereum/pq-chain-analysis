---
id: stabylinkverifyingpaymaster-5fa32a26-rotate-signer-before-migrating
format: 2
title: Paymaster signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer moves to real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5fa32a26a1e8b8999cea0ce8876dc3359874690f'
  name: StabyLinkVerifyingPaymaster
  code: verified
  code_url: https://etherscan.io/address/0x5fa32a26a1e8b8999cea0ce8876dc3359874690f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5c4ea3388f27feeefd1620572a5736e9eb2f1762'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call setVerifyingSigner with a new key before moving the signer's account to real code.
evidence_level: source
checks:
- id: name
  source: '0x5fa32a26a1e8b8999cea0ce8876dc3359874690f'
  file: src/VerifyingPaymaster.sol
  line: 11
  has: contract StabyLinkVerifyingPaymaster is
  says: the contract name
  for:
  - name
- id: recover
  source: '0x5fa32a26a1e8b8999cea0ce8876dc3359874690f'
  file: src/VerifyingPaymaster.sol
  lines:
  - 80
  - 99
  has: if (hash.recover(signature) != verifyingSigner) {
  says: validatePaymasterUserOp compares the recovered address with verifyingSigner
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x5fa32a26a1e8b8999cea0ce8876dc3359874690f'
  file: src/VerifyingPaymaster.sol
  line: 35
  has: function setVerifyingSigner(address _newSigner) external onlyOwner {
  says: the owner replaces the signer with setVerifyingSigner
  for:
  - action
  - justification
  - what
- id: signer
  call: '0x5fa32a26a1e8b8999cea0ce8876dc3359874690f'
  fn: verifyingSigner()(address)
  is: '0x5C4EA3388F27FEeEfD1620572A5736E9eB2f1762'
  says: the stored signer
  for:
  - what
- id: signer-code
  code: '0x5c4ea3388f27feeefd1620572a5736e9eb2f1762'
  is: empty
  says: the signer's account has no code
  for:
  - what
- id: signer-nonce
  nonce: '0x5c4ea3388f27feeefd1620572a5736e9eb2f1762'
  is: 8
  says: the signer's account has sent 8 transactions
  for:
  - notes
- id: owner
  call: '0x5fa32a26a1e8b8999cea0ce8876dc3359874690f'
  fn: owner()(address)
  is: '0x5C4EA3388F27FEeEfD1620572A5736E9eB2f1762'
  says: the owner that can call setVerifyingSigner
  for:
  - justification
- id: ep
  call: '0x5fa32a26a1e8b8999cea0ce8876dc3359874690f'
  fn: entryPoint()(address)
  is: '0x0000000071727De22E5E9d8BAf0edAc6f37da032'
  says: the paymaster names this EntryPoint
  for:
  - what
- id: dep
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fa32a26a1e8b8999cea0ce8876dc3359874690f'
  is: 0
  says: the EntryPoint holds a deposit of 0 for the paymaster
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5fa32a26a1e8b8999cea0ce8876dc3359874690f'
  is: 0
  says: the paymaster holds 0 ETH
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: signer-setter-owner
  call: '0x5fa32a26a1e8b8999cea0ce8876dc3359874690f'
  fn: setVerifyingSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x5c4ea3388f27feeefd1620572a5736e9eb2f1762'
  is: []
  says: the owner can replace the signer with a direct call
  for:
  - notes
- id: signer-setter-stranger
  call: '0x5fa32a26a1e8b8999cea0ce8876dc3359874690f'
  fn: setVerifyingSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa70000000000000000000000001111111111111111111111111111111111111111'
  says: anyone else is refused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x5fa32a26, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: state: the card does not say the paymaster is dormant (0 txs in 90 days, EntryPoint deposit 0,
    balance 0) although the owner could restart it; a notice must state the dormancy and whose money (operator''s)
    (the card was edited after this answer)'
- who: reader-111, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL card: validatePaymasterUserOp compares the recovered address with verifyingSigner
    and the owner replaces it with setVerifyingSigner; the refuter''s only objection was that the card left the
    paymaster''s state unread, and the author added the EntryPoint deposit and ETH balance reads (stated as values
    only).'
- who: "reader-111"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover (VerifyingPaymaster.sol:80-99) compares hash.recover(signature) with verifyingSigner; setVerifyingSigner is onlyOwner (l.35); signer has no code, nonce 8; deposit and balance read 0."
  claims: "e42a83ad15aae7eff616df2cfd458233691c01c9a505e19af6c474a5fa29bbcc"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "ee218409880ad8566000c5fc6cd032e4215ebf4c81e570d031d13463434e9b70"
- who: "CPerezz:census-01a28342-StampF, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Covered: setVerifyingSigner is onlyOwner, owner 0x5c4ea338 succeeds by direct call, stranger refused (new checks ok); no $ figure; unfixed removed correctly"
  claims: "bc1a2e2aa36b3444e89cc704f1ab10401ff8e829b3058881fb89db10b3bd209a"
related: []
---

## What happens

This paymaster accepts an operation when the signature in its data recovers to verifyingSigner, an account without code; setVerifyingSigner replaces it. If that signer's account takes real code, sponsorship stops: the recovery runs before any code of the signer.

## Evidence

- [validatePaymasterUserOp](https://etherscan.io/address/0x5fa32a26a1e8b8999cea0ce8876dc3359874690f#code) compares the recovered address with verifyingSigner.

## Reviewer notes

### Mechanism

recover: the recovered address is compared with the stored signer. rotate: the setter is onlyOwner. owner, signer: the owner and the signer read the same address, an account with no code (signer-code, owner-code) that has sent transactions (signer-nonce).

### Checks

- Header facts: this address alone, at block 26,438,999.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: covered under the census session's ruling on #5704 (AGENTS.md ruling 1 of 2026-12-23): a live owner replaces the signer by a direct call behind onlyOwner; unfixed no-vouch removed.
