# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
sThUSD holders whose accounts take real code lose the permit shortcut

Contract: sThUSD 0xf7af0a8079f12f19533b0df69ce7ee6718b0c46f · project tharwa-finance
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0xf7af0a8079f12f19533b0df69ce7ee6718b0c46f#code)

Why this severity: Nothing breaks unless a holder moves its account to real code, and approve still works for it.

What happens: This vault's share token lets a holder approve a spender by signed permit or a direct approve. permit recovers the signature with ECDSA and requires it to equal the holder, so a holder whose account takes real code loses the permit path; an EIP-7702 delegation keeps it working.

What the team can do: Tell holders that permit fails once their account takes real code, and approve from that account still works.

Evidence:
- [permit](https://etherscan.io/address/0xf7af0a8079f12f19533b0df69ce7ee6718b0c46f#code) recovers the signer with ECDSA and requires it to equal the holder, with no ERC-1271 signature check beside it.
- [approve](https://etherscan.io/address/0xf7af0a8079f12f19533b0df69ce7ee6718b0c46f#code) sets the caller's own allowance without a signature.
- [This vault](https://etherscan.io/token/0xf7af0a8079f12f19533b0df69ce7ee6718b0c46f) holds 88,981.86 thUSD against 56,405.22 sThUSD outstanding; 14 transfers of the shares were logged in the 90 days to the block, the last in block 26,278,800.

# Sentences of What happens

- what-1: This vault's share token lets a holder approve a spender by signed permit or a direct approve.  (checks: permit-recover, permit-owner, approve)
- what-2: permit recovers the signature with ECDSA and requires it to equal the holder, so a holder whose account takes real code loses the permit path; an EIP-7702 delegation keeps it working.  (checks: permit-recover, permit-owner, no-1271, no-1271-legacy)

# Other parts and their checks

- evidence-1: checks permit-recover, permit-owner, no-1271, no-1271-legacy
- evidence-2: checks approve
- evidence-3: checks supply, held-thusd, transfers
- justification: checks permit-recover, permit-owner, approve
- action: checks approve
- whose (users): checks supply, held-thusd, asset-addr
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "tharwa-finance"}

# The author's checks, as run

- [ok] permit-recover: permit recovers the signature's signer with ECDSA
    {"source": "0xf7af0a8079f12f19533b0df69ce7ee6718b0c46f", "file": "ERC20Permit.sol", "line": 59, "has": "address signer = ECDSA.recover(hash, v, r, s);"}
    found: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol lines 59-59: address signer = ECDSA.recover(hash, v, r, s);
- [ok] permit-owner: permit requires the recovered signer to equal the holder and otherwise reverts
    {"source": "0xf7af0a8079f12f19533b0df69ce7ee6718b0c46f", "file": "ERC20Permit.sol", "lines": [60, 62], "has": "if (signer != owner) {"}
    found: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol lines 60-62: if (signer != owner) { revert ERC2612InvalidSigner(signer, owner); }
- [ok] no-1271: the code holds no final ERC-1271 isValidSignature selector
    {"bytecode": "0xf7af0a8079f12f19533b0df69ce7ee6718b0c46f", "has": "1626ba7e", "absent": true}
    found: absent in 21,217 bytes
- [ok] no-1271-legacy: the code holds no legacy isValidSignature selector
    {"bytecode": "0xf7af0a8079f12f19533b0df69ce7ee6718b0c46f", "has": "20c13b0b", "absent": true}
    found: absent in 21,217 bytes
- [ok] approve: approve sets the caller's own allowance from the caller alone, without a signature
    {"source": "0xf7af0a8079f12f19533b0df69ce7ee6718b0c46f", "file": "ERC20.sol", "lines": [120, 124], "has": "address owner = _msgSender();"}
    found: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol lines 120-124: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender(); _approve(
- [ok] supply: 56,405.22 sThUSD of shares are outstanding at the block
    {"call": "0xf7af0a8079f12f19533b0df69ce7ee6718b0c46f", "fn": "totalSupply()(uint256)", "is": 56405222470327554021463}
    found: 56405222470327554021463
- [ok] held-thusd: the vault holds 88,981.86 thUSD at the block
    {"call": "0x76972f054ab43829064d31ff5f3acc5fabe57fe8", "fn": "balanceOf(address)(uint256)", "args": ["0xf7af0a8079f12f19533b0df69ce7ee6718b0c46f"], "is": 88981862457764022988836}
    found: 88981862457764022988836
- [ok] asset-addr: the vault's underlying asset is the mainnet thUSD token
    {"call": "0xf7af0a8079f12f19533b0df69ce7ee6718b0c46f", "fn": "asset()(address)", "is": "0x76972F054aB43829064d31fF5f3AcC5Fabe57FE8"}
    found: 0x76972f054ab43829064d31ff5f3acc5fabe57fe8
- [ok] not-paused: the vault is not paused at the block
    {"call": "0xf7af0a8079f12f19533b0df69ce7ee6718b0c46f", "fn": "paused()(bool)", "is": "false"}
    found: False
- [ok] cooldown-off: the cooldown is off at the block, so the standard withdraw and redeem paths are on
    {"call": "0xf7af0a8079f12f19533b0df69ce7ee6718b0c46f", "fn": "cooldownPeriod()(uint256)", "is": 0}
    found: 0
- [ok] transfers: 14 transfers of the shares were logged in the 90 days to the block, the last in block 26,278,800
    {"logs": "0xf7af0a8079f12f19533b0df69ce7ee6718b0c46f", "topic": "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef", "from": 25790999, "to": 26438999, "count": 14}
    found: 14 logs in blocks 25,790,999 to 26,438,999, the last in block 26,278,800
- [ok] team-source: the contract's verified source names the team's site, tharwa.finance
    {"source": "0xf7af0a8079f12f19533b0df69ce7ee6718b0c46f", "file": "sThUSD.sol", "line": 10, "has": "tharwa.finance"}
    found: src/sThUSD.sol lines 10-10: visit : https://tharwa.finance
- [skip] team-ref: the team's repository at a pinned commit names this address its mainnet sThUSD
    {"ref": "https://github.com/tharwa-finance/contracts-v0/blob/5bcea57e2c9a58ebca6f35b09d6a6eabecd02273/README.md"}
    found: a written record, not re-run
- [ok] stray-code: the family's other address runs code of the same 21,217 bytes
    {"code": "0x3f34758001e8850c0c350f2d19fdc9fd3e80e959", "is": "contract", "bytes": 21217}
    found: contract, 21,217 bytes
