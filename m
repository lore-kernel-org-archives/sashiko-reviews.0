Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.16.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975403;
	b=gEPllPtp4Uk9rTmMvRbZAk6EwkXUSOSDC76aT85ouj6XpoPBnkZTvnYF8ni0sR1DbOCT
	 jjkDfBckb3T+3GVb1r1QGRjvN5RxSQQG8+DuZfuC4lwy0izo9AI1cQvuIF/v+JAPC+xzF
	 pR5SAPcCF+ywfef8F6Qxs0/gLrWGem30TEQxqoUVblRYXp2Xopo4o8+sghDBgsNS479Xs
	 Hpp4knhsta6UjmNiDJoipPQD/w9WBRnJB1deWPn3nZQn/onY/DLG958CTzreXskMBgwMJ
	 1KQAFjY7XZsVhsvHU3OltMDg1dhLxplhfZzzF/PtseJgQn0fBNm82O1Ml3iqK7FWA6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975403;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-QQ-SENDSIZE:
	 Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=x9fME92VZHXt0TF5R+4B7FYvGfGRTs1lzRMP9GE8whY=;
	b=Kow2T0T4J+5uYq2swtIUUmHfk4aq9UOJRipPFlqCzMueu/y8k/nBdzhnIvtBefimLPOD
	 1u/yxvgLykmTNvgMmSZVrSv9dpFrVSGn7zH+9uNPknVTm98P06O3fjMVfyxlPtrENyEoT
	 0/N/pS1TOcBq6G9v/ILoa7glleHqOfuhp02FxHKc1p1jRIcvGxCPAecsfNtw6U4R8X5QO
	 VtnQQaKE/HDdAtM4aiimD0VYwI6bK9izNUNhmIyBALuKTaB9sGbGxIq+191GRmiGw687V
	 SyV50aRb0NBK+YehqtEIOAtC944xHM7jrsSHAYEU9Ndd4tLfxAjmGbMIpTpINkfjIHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=smail.nju.edu.cn;
	spf=pass smtp.mailfrom=smail.nju.edu.cn;
	dkim=pass header.d=smail.nju.edu.cn header.i=@smail.nju.edu.cn header.a=rsa-sha256 header.s=iohv2404 header.b=jh99FaaV;
	arc=none smtp.remote-ip=54.206.16.166
Received: from smtpbgau1.qq.com (smtpbgau1.qq.com [54.206.16.166])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5577D606A31A
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 07:50:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5577D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=smail.nju.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=smail.nju.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=smail.nju.edu.cn header.i=@smail.nju.edu.cn header.a=rsa-sha256 header.s=iohv2404 header.b=jh99FaaV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=smail.nju.edu.cn;
	s=iohv2404; t=1796975375;
	bh=x9fME92VZHXt0TF5R+4B7FYvGfGRTs1lzRMP9GE8whY=;
	h=Message-ID:Date:MIME-Version:Subject:To:From;
	b=jh99FaaV0tC1xErmz+v2aOclxOYj8l2W2j0RGwIieepSDOXRWkHkov4rODufsuCQw
	 Tf8eyrM/GN6ovOeG6HDLvLP8h+dhLwTOLsxidnGcLeT1pDZ0SYzUs9F7MZHV986KLe
	 kOaMsQy/LS3FhgucpkSn1B9RGR3Qa9rPoV5ng14k=
X-QQ-mid: zesmtpgz6t1796975371t1aea09a5
X-QQ-Originating-IP: rYpKQF3+GJ7P4DwEYz/GJLKYp3MrO1hTL5QiXb3vaMQ=
Received: from [127.0.0.1] ( [153.3.21.110])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 11 Dec 2026 15:49:25 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 1073386367287018021
Message-ID: <23C9A70ABE24C39B+085a6fd6-a301-4d8d-b365-cc8f9aa88a4d@smail.nju.edu.cn>
Date: Fri, 11 Dec 2026 15:49:22 +0800
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/nouveau/uvmm: reject OP_MAP_SPARSE overlapping
 same-job OP_UNMAP
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
References: <9AFF213AF8BB1CEC+20261211045137.2865420-1-peiyang_he@smail.nju.edu.cn>
 <sashiko-outbox-262593@kernel.org>
Content-Language: en-US
From: Peiyang He <peiyang_he@smail.nju.edu.cn>
Autocrypt: addr=peiyang_he@smail.nju.edu.cn; keydata=
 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
 Jf2f8FkzVjySi3JGfg==
In-Reply-To: <sashiko-outbox-262593@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:smail.nju.edu.cn:qybglogicsvrsz:qybglogicsvrsz4b-0
X-QQ-XMAILINFO: OQNQM5UP8StMLnLgiU7+OvdzR1h5XmjYkIcy9bDMwdehTmKbPAmMYgLD
	SfIA9wndfWzzz9apfMfUMfEI/r6tax+gJG11beQVwCyXu8h0NxF6uCb4PQm+QZ8uIwhcwb4
	bbKnm65qP2qB7mfFK5dt0+E3CCaDM93r/LBv9h7xzq2Iz6SA4rdCOyfjsMSPGOizJX1ihXm
	mjnU5N+FKvfBB/lfXmK1c0hMzjxtCuqPHxKaydTx88XErjdMcML6EIt+2z3JehBed93WCNP
	NwdWz3/ZXeXHJkZhc7M0GPVaIeeuWM0T7Ox4C3uOHAgTUDkK3CAW3aofdHeFxCI3+crjpla
	uic7npW9Q4I3902kypHVra26fTbo7xTwIe/EZp/oKuizbIOgDqSIilDqx4q8ddhv1iPn0gE
	JABLuQ2TZ7pQlEDXMLYGfcmPG7Hlx2/c35qbNT028XZFGJpQj/7Loy12rBZf8v35lwgnBHW
	6MwyNjdJGgtTwXL+dDfGGnBpZrqYf88d1sV8hEAq1fizBAJelPSVVChWU92/a5DIQtgc/Hp
	2Wj0FKZO58HZtkcdzrdYzWydpKbSSd+U8FZkowYaPuH+SSJlgCb/BDeUQ7pLEsveIZnMlUQ
	P4UbPEElOCFkR4zlSBcXej99o0Sllevjn7MWR1GX0t0/+fwNx/AwgPbZj5qck0P5vXgXmiN
	TGnzm3VwyxmLBa4zPcNES06pVyQR8oah9Gp0riZcIbnefIOKmZ+1WnG8M9wjZS4nVPPD9GS
	Sut8B/TwA+xm/zMFaC5dTue0ZMF2D1Qr2U+vdXNgwMdG9DY6NI4HnNxpcbc5tuFhryn5IHY
	Oe5NpbSP8y4ZWMj8ki/uGRebAYOgHUNqvIBUSiOsocqcbx1Ga3iIAv07xlaV61O9NAl0j54
	ZXp6lWXipRSYyS3JmDqCYqomjhXwzzzKs6XJlEkaq/U55Z0KVgb9rsJSw0M/hrOZQnp7Xx2
	5FD6Gqg4aPyKHxHZsJ2hjOUJwaa1BQywvL/7MSx37Rr0AS0lVn81nsWVkxQmq8dEgwYf/uV
	yHLzgOCQOJNbV4DyAzclYke4qCuR1SDXJGuBABAQ==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
X-QQ-RECHKSPAM: 0

On 2026/12/11 13:06, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Can this prefix walk turn bind_validate_region() into an O(N^2) loop over
> cur_job->ops?
> 
> bind_validate_region() calls bind_validate_map_sparse() for every
> OP_MAP_SPARSE op, and nouveau_uvmm_vm_bind_ucopy() copies req->op_count
> ops via u_memcpya() with no upper cap.  Even with no OP_UNMAP ops in the
> job, a large batch of OP_MAP_SPARSE ops walks the prefix on every op.
> 
> Because the loop runs under sched->mutex (held by nouveau_job_submit())
> without cond_resched() or a signal check, an unprivileged render-node user
> can trigger a prolonged unkillable CPU stall blocking VM_BIND submissions
> on the client, or a soft lockup on CONFIG_PREEMPT_NONE kernels.
> 
> Tracking whether an OP_UNMAP has been seen avoids the scan for pure sparse
> batches, and indexing preceding OP_UNMAP ranges in a temporary maple or
> interval tree would avoid quadratic scaling when both op types are mixed.
> 

This catch is reasonable to me. Will fix this in V2.
