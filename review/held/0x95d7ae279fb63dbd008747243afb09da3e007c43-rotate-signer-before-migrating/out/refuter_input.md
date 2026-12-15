# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Staking contract's withdrawal signer must be replaced before it takes real code

Contract: unnamed 0x95d7ae279fb63dbd008747243afb09da3e007c43
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0x95d7ae279fb63dbd008747243afb09da3e007c43#code)

Why this severity: Withdrawals stop if the stored signer moves to real code; the owner can replace that key first.

What happens: This staking contract pays withdrawals only on a signature from one stored signer key, which the owner can replace. If that key's account takes real code, withdrawals fail; an EIP-7702 delegation keeps working. It is dormant: its staking token is itself, stake reverts and no credential exists.

What the team can do: Replace the signer with setSigner before the signer's account moves to real code.

Evidence:
- The [contract's code](https://etherscan.io/address/0x201c55b23bd84e8900c8d3dee52bfcaa2d24254f#code) recovers the signer with ecrecover and compares it with the stored signer, else it reverts with "signer error".

# Sentences of What happens

- what-1: This staking contract pays withdrawals only on a signature from one stored signer key, which the owner can replace.  (checks: ecrecover, signer-compare, signer, wrong-signer, set-signer-owner, set-signer-other)
- what-2: If that key's account takes real code, withdrawals fail; an EIP-7702 delegation keeps working.  (checks: ecrecover, signer-compare, signer-eoa)
- what-3: It is dormant: its staking token is itself, stake reverts and no credential exists.  (checks: clh-self, stake-reverts, note-supply)

# Other parts and their checks

- evidence-1: checks ecrecover, signer-compare, wrong-signer
- justification: checks ecrecover, signer-compare, wrong-signer, set-signer-owner, owner
- action: checks set-signer-owner, set-signer-other, owner
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] ecrecover: the code calls the ecrecover precompile (address 1) with the hash, v, r and s
    {"bytecode": "0x201c55b23bd84e8900c8d3dee52bfcaa2d24254f", "has": "6000600187878787604051600081526020016040526040516127069493929190614"}
    found: present in 17,420 bytes
- [ok] signer-compare: the code compares an address with the one stored in slot 0x97, the signer
    {"bytecode": "0x201c55b23bd84e8900c8d3dee52bfcaa2d24254f", "has": "609760009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1614"}
    found: present in 17,420 bytes
- [ok] signer: the stored signer at the block
    {"call": "0x95d7ae279fb63dbd008747243afb09da3e007c43", "fn": "signer()(address)", "is": "0x7e8bd9cc054dd516003d09f4e64d92cefea67c12"}
    found: 0x7e8bd9cc054dd516003d09f4e64d92cefea67c12
- [ok] signer-slot: slot 0x97 holds the signer
    {"storage": "0x95d7ae279fb63dbd008747243afb09da3e007c43", "slot": "0x97", "is": "0x0000000000000000000000007e8bd9cc054dd516003d09f4e64d92cefea67c12"}
    found: 0x0000000000000000000000007e8bd9cc054dd516003d09f4e64d92cefea67c12
- [ok] signer-eoa: the signer's account has no code at the block
    {"code": "0x7e8bd9cc054dd516003d09f4e64d92cefea67c12", "is": "empty"}
    found: empty, 0 bytes
- [ok] wrong-signer: a withdrawal signed by a key other than the stored signer is refused at the signer check
    {"call": "0x95d7ae279fb63dbd008747243afb09da3e007c43", "from": "0x0000000000000000000000000000000000000002", "data": "0x05e1c27a00000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f16ea9a3478698f695fd1401bfe27e9e4a7e8e3da94aa72b021125e31fa899cc573c48ea3fe1d4ab61a9db10c19032026e3ed2dbccba5a178235ac27f94504311c00000000000000000000000000000000000000000000000000000000000000", "reverts_with": "signer error"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: signer error', 'data': '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000)
- [ok] owner: the owner at the block
    {"call": "0x95d7ae279fb63dbd008747243afb09da3e007c43", "fn": "owner()(address)", "is": "0x3b5594344a687e03984080b11d1e22239cac7bb2"}
    found: 0x3b5594344a687e03984080b11d1e22239cac7bb2
- [ok] owner-live: the owner's account has sent transactions
    {"nonce": "0x3b5594344a687e03984080b11d1e22239cac7bb2", "is": 20}
    found: 20
- [ok] set-signer-owner: the owner can call setSigner to install a new signer
    {"call": "0x95d7ae279fb63dbd008747243afb09da3e007c43", "from": "0x3b5594344a687e03984080b11d1e22239cac7bb2", "data": "0x6c19e7830000000000000000000000000000000000000000000000000000000000000001", "is": "0x"}
    found: 0x
- [ok] set-signer-other: only the owner can replace the signer
    {"call": "0x95d7ae279fb63dbd008747243afb09da3e007c43", "from": "0x0000000000000000000000000000000000000002", "fn": "setSigner(address)()", "args": ["0x0000000000000000000000000000000000000001"], "reverts_with": "Ownable: caller is not the owner"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Ownable: caller is not the owner', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000)
- [ok] clh-self: the staking token is set to this address itself
    {"call": "0x95d7ae279fb63dbd008747243afb09da3e007c43", "fn": "CLH()(address)", "is": "0x95d7ae279fb63dbd008747243afb09da3e007c43"}
    found: 0x95d7ae279fb63dbd008747243afb09da3e007c43
- [ok] stake-reverts: a stake call reverts at the token transfer
    {"call": "0x95d7ae279fb63dbd008747243afb09da3e007c43", "from": "0x0000000000000000000000000000000000000002", "fn": "stake(uint256,uint256,bool)()", "args": [1, 1, false], "reverts_with": "SafeERC20: low-level call failed"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: SafeERC20: low-level call failed', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000)
- [ok] note-supply: the staking credential (note()) has no tokens issued
    {"call": "0xf1e78b211ae3b532650aab15ce5976f950cbb991", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] note: note() names the staking credential contract
    {"call": "0x95d7ae279fb63dbd008747243afb09da3e007c43", "fn": "note()(address)", "is": "0xf1e78b211ae3b532650aab15ce5976f950cbb991"}
    found: 0xf1e78b211ae3b532650aab15ce5976f950cbb991
- [ok] eth: the address holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x95d7ae279fb63dbd008747243afb09da3e007c43"], "is": 0}
    found: 0
