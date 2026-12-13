---
id: vbtctoken-e1406825-signed-shortcut-lost
format: 2
title: VBTC holders lose the signed approve shortcut once their account has real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve stays open, so nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe1406825186d63980fd6e2ec61888f7b91c4bae4'
  name: VbtcToken
  project: strudel-finance
  code: verified
  code_url: https://etherscan.io/address/0xd3e10fa28a25117ff22053cf15085b0a9c64fd1e#code
  proxy_of: '0xd3e10fa28a25117ff22053cf15085b0a9c64fd1e'
  copies: 1
  upgradeable: 'yes'
  admin: '0xeb3326f6b610d7ae3312d863f70d608c70435e9f'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve with a direct call before moving their account to real code; permit stops working
  there.
evidence_level: source
checks:
- id: symbol
  call: '0xe1406825186d63980fd6e2ec61888f7b91c4bae4'
  fn: symbol()(string)
  is: VBTC
  says: the token this proxy serves is VBTC
  for:
  - what
- id: supply
  call: '0xe1406825186d63980fd6e2ec61888f7b91c4bae4'
  fn: totalSupply()(uint256)
  is: '23272387640000000000'
  says: the supply at the block is 23.27238764 VBTC
  for:
  - evidence-3
  - whose
- id: holds-none
  call: '0xe1406825186d63980fd6e2ec61888f7b91c4bae4'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe1406825186d63980fd6e2ec61888f7b91c4bae4'
  is: '0'
  says: the token contract holds none of its own tokens
  for:
  - evidence-3
  - whose
- id: impl
  storage: '0xe1406825186d63980fd6e2ec61888f7b91c4bae4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000d3e10fa28a25117ff22053cf15085b0a9c64fd1e'
  says: the proxy delegates to the VbtcToken code at 0xd3e10fa2
  for:
  - notes
- id: permit-ecrecover
  source: '0xd3e10fa28a25117ff22053cf15085b0a9c64fd1e'
  file: contracts/VbtcToken.sol
  line: 302
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0xd3e10fa28a25117ff22053cf15085b0a9c64fd1e'
  file: contracts/VbtcToken.sol
  line: 303
  has: recoveredAddress == owner
  says: the recovered address must equal the owner named in the permit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xd3e10fa28a25117ff22053cf15085b0a9c64fd1e'
  file: contracts/VbtcToken.sol
  line: 304
  has: _approve(owner, spender, value);
  says: a valid permit sets the named owner's allowance for the spender
  for:
  - what
  - whose
- id: permit-live
  call: '0xe1406825186d63980fd6e2ec61888f7b91c4bae4'
  data: '0xd505accf000000000000000000000000f11cdb3f351839c8f1936561d394f1bf207edbc900000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b2311818556dcced780038b066129f26cee1d17a67dfd8c40d00fd97e5858b2467ee9c69535b48839bf67676c45fb1d6b61da385c9d815971ad647bebbf768926'
  is: 0x
  says: a permit signed for account 0xf11cdb3f is accepted at this address at the block
  for:
  - what
- id: permit-bad
  call: '0xe1406825186d63980fd6e2ec61888f7b91c4bae4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0xf11cdb3f351839c8f1936561d394f1bf207edbc9'
  - '0x1111111111111111111111111111111111111111'
  - '1000000000000000000'
  - '2000000000'
  - '27'
  - '0x2311818556dcced780038b066129f26cee1d17a67dfd8c40d00fd97e5858b246'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'VBTC: INVALID_SIGNATURE'
  says: a permit whose signature does not recover the named owner reverts
  for:
  - evidence-1
- id: approve-source
  source: '0xd3e10fa28a25117ff22053cf15085b0a9c64fd1e'
  file: '@openzeppelin/contracts-ethereum-package/contracts/token/ERC20/ERC20.sol'
  lines:
  - 145
  - 148
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) { _approve(_msgSender(),
    spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0xe1406825186d63980fd6e2ec61888f7b91c4bae4'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '1000000000000000000'
  from: '0xf11cdb3f351839c8f1936561d394f1bf207edbc9'
  is: 'true'
  says: a direct approve call from a plain account succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xd3e10fa28a25117ff22053cf15085b0a9c64fd1e'
  has: 1626ba7e
  absent: true
  says: the code this proxy runs has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xd3e10fa28a25117ff22053cf15085b0a9c64fd1e'
  has: 20c13b0b
  absent: true
  says: it has no legacy ERC-1271 selector either
  for:
  - notes
- id: team
  source: '0xd3e10fa28a25117ff22053cf15085b0a9c64fd1e'
  file: contracts/StrudelToken.sol
  line: 22
  has: __ERC20_init("Strudel Finance", "$TRDL");
  says: 'the verified source names the team: Strudel Finance'
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-e1406825, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: VBTC (VbtcToken), a 2,261-byte proxy at 0xe1406825 of 0xd3e10fa2 with verified source: permit recovers
    with ecrecover and takes a (v, r, s) signature, neither ERC-1271 selector exists, and approve sets _allowances[msg.sender][spender]
    with no signature, so a holder whose account takes real code loses only the signed approval. A valid permit
    for 0xf11cdb3f (no code at the block) succeeds at the proxy and a wrong-signature one reverts VBTC: INVALID_SIGNATURE;
    approve returns true at the proxy from a plain account and from a sender that has code. project strudel-finance
    rests on contracts/StrudelToken.sol line 22 (Strudel Finance), an imported file of the same verified bundle
    and the only line naming the project. The token''s 23.27238764 VBTC supply is with other accounts, the /bin/bash
    is this proxy''s own 0 ETH and self-balance, and the card never claims permit has been used because no logs
    were read. The refuter agreed. INFORMATIONAL, liveness.'
- who: "reader-62"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires the named owner, no ERC-1271 selector exists, a valid permit executes at the proxy, and a direct approve from a plain or code-bearing sender succeeds."
  claims: "8b71e8189f0e4b4c26e8bb6584af9775e85eb634baeae19cfaaad07ba1673d60"
related: []
---

## What happens

VBTC holders can set an allowance with an offline ECDSA signature through permit, or by calling approve directly. Under the change, a holder whose account takes real code loses permit, and with it gasless approvals; approve keeps working. A holder with an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0xd3e10fa28a25117ff22053cf15085b0a9c64fd1e#code) recovers the signer with ecrecover and accepts the call only when the recovered address is the owner named in it.
- [approve](https://etherscan.io/address/0xd3e10fa28a25117ff22053cf15085b0a9c64fd1e#code) sets the caller's own allowance with no signature, and a direct approve call from a plain account succeeds at the block.
- [The token](https://etherscan.io/address/0xe1406825186d63980fd6e2ec61888f7b91c4bae4#code) has a supply of 23.27238764 VBTC at the block and holds none of it.

## Reviewer notes

### Mechanism

The proxy 0xe1406825 (EIP-1967 slot -> VbtcToken 0xd3e10fa2, admin 0xeb3326f6) runs VbtcToken.permit (contracts/VbtcToken.sol lines 285-305): it requires an unexpired deadline, rebuilds the EIP-712 digest from DOMAIN_SEPARATOR, PERMIT_TYPEHASH, owner, spender, value, nonces[owner] and deadline, calls ecrecover (line 302), requires the recovered address to equal the owner named in the call (line 303) and then calls _approve(owner, spender, value) (line 304). ERC20UpgradeSafe.approve (ERC20.sol lines 145-148) calls _approve(_msgSender(), spender, amount) with no signature. The DOMAIN_SEPARATOR read at the proxy is the value computed at initialize for this address and chain 1 (recomputed off chain from the EIP-712 type hash, the name 'Strudel BTC', version '1' and this address), so a permit signature is bound to this address. A permit signed for a fresh account is accepted at the proxy at the block (check permit-live) and a wrong signature reverts VBTC: INVALID_SIGNATURE (check permit-bad), so the comparison runs here. Under EIP-8151 a recovery returns no address for an account with real code and still returns one for an account holding an EIP-7702 delegation, so only real code loses permit. No other function of VbtcToken recovers a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for accounts with real code: permit compares the recovered address only with ecrecover (VbtcToken.sol lines 302-303), and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the runtime code this proxy runs.
- Ruled out: a fixed gas amount on the recovery: permit calls the ecrecover builtin and forwards no gas limit, so nothing fails here with nobody migrating; the dossier holds no replay of this contract, so no sender-gas-limit card is cited.
- Ruled out: another recovery in the code this proxy runs: the only ecrecover in VbtcToken.sol is permit's (line 302); the permit in StrudelToken.sol belongs to the separate $TRDL token, not to this implementation.
- Ruled out: an unused address: the proxy runs the implementation (check impl), totalSupply reads 23.27238764 VBTC and the token contract's own balance is 0, so the supply sits with other accounts.
- Ruled out: a claim that permit is in use: the dossier has no use data and logs were not read; the card states what the code does, not that a permit has been submitted.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
