Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798136267;
	b=p/j3rlMHd093l5AUPr6TdEsnQYBeFTaoW5RIHpAr6KTkIlPo/v3hunA9ZCwvkpiPW1ix
	 xNG3Yb15kdwvYBYBy64S9Giay7eHPEoRpTSWOwOIbAe9t+UzbMKD9rv0L23a430ooDoOi
	 BOzmTDtxJhZO6N3BhFhMycr3BRnRG4Z5VMkKLoo2JRYLC7X6Q6FnFbf74u2ejaYXchufe
	 Zx+RQU1eNwgPK80dFlnN34EcjeMiA4WHDfsn8EP+j3aLMpNonCjRuAqLjYjgTbjS0mdiX
	 DbUoib0pNyBsYH0ZexOISVkqQGzc6xQkgqF9CUDikKZYaGcbiMCnlZgqMZSxSEB3sbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798136267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=+sKx0R9D05mx9IE277mTZMxdZabmRkkzRKcuqJ0igBI=;
	b=34NMozdQ6zixsIkKRqJLjzz2L6yOIjbdXVPccJvnsE00+u6d0FErDpnyCtAvbp4lzu0/
	 4A/UdpPNQilE0VHnHapvXr/yr2RDn72D8EO14BtRC4A9BVdvAVQogosT/dJDiPLo57nxw
	 Rnx02mgA7nrorb1O/tbXwFiI15ZFI4o+bRf1H3fZjebuhKrOtD7SfKNTSyd6N2uarrJ/M
	 4cNdhRHq+n+TQPJr5N4qYJTj3r9xxyoLktBqAXHh4JFfBFPyVVU9g81v7R0bvDeTYDXzq
	 OXtaehnbi/CtSLa4iGWIID4Xf3c9h56OAEkB32q4OatpN3BeV14zWSDOQASdPbPAEmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tasoulas.net;
	spf=none smtp.mailfrom=tasoulas.net;
	dkim=pass header.d=tasoulas-net.20260707.gappssmtp.com header.i=@tasoulas-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=caoixIZp;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5571606A31F
	for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 18:17:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5571606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tasoulas.net
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tasoulas.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tasoulas-net.20260707.gappssmtp.com header.i=@tasoulas-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=caoixIZp
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so1900154f8f.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 10:17:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tasoulas-net.20260707.gappssmtp.com; s=20260707; t=1798136265; x=1798741065; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+sKx0R9D05mx9IE277mTZMxdZabmRkkzRKcuqJ0igBI=;
        b=caoixIZpBhyuTzrxPYjJVhnDskaGGmS5uAnZO0NjN/Z2gZQ7jyWQdDW0G2MrzKXbT+
         mX5zq3CPYalE5BXHLCSeDD52cVdvyG5/FbtOYqTcOCImEY4sHHCeLkmd9IN7ckR73w9n
         pQzZ/5uDbvuxfPYYiP6OswqdXSa2tqdGaJod4qWsEBvQoPMF/LHJn5LAgdXjpEYveYmI
         gOK0iE1nTPV9bPDB7dqP3uTS5TSk20tKxlu65a35wEScFHyUCsFalf22f2d98i4wIEcj
         cUZ+2mV04mj7TxLa32z7oNSJ/j12rZenrkLw9Ahgx40t8jVLZyMpIQ4UocJSYQOUkRiN
         x8ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798136265; x=1798741065;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+sKx0R9D05mx9IE277mTZMxdZabmRkkzRKcuqJ0igBI=;
        b=wLSDphzSj8vCB7wgNFi38ZmfOhlbb63vrOR5SumzQ8eDY7Rt+C4yR90MvPwjUkD8gA
         Refp1Qkf52523U2olJl7R2Qr7lclvMauPqBGa4NHCCLwqNxF0n9WWieaifSzdc/WPcRE
         7J2MPQ3AZshK2Kq/vUlgLRE1+STxfldkC+9AF7viU4OqyBH63qo+h58DHTcRlyiGWLTc
         TpfPvbX9ym4b62rMdlHXDcl6KTYxC5UZ9MPPycFMp1iQ8pINp1bR0rFepmnOeup+A81p
         i9SkVF8nnJWpGpq7QPtjltvGVgCq/8tnJA3sT7iwJSFEUz01Fna936NxTKYvLkBNQsbD
         xfdg==
X-Gm-Message-State: AB4q+uGdyVghaOErdxqLnQhnTecr7kFS30IlDSoIpCJb3+FnaWhQcNA7
	EiwiXllVoo8zezomZMsS6uuQ8saTdtnihNwQa1VUmIacxHulm0Wysb+8Z7woAW0bqzpDXDp9fLk
	tF5w5
X-Gm-Gg: AZFdTZeaswbIdiYzok8Zl1Vqbhp8JM0qdH51V7hKtOadGCEhbxg7M2iVZ9lBSlFuhPy
	B8t8AWJTWdJ/AldLP6fMGTQk7MUMEgGwWqff5fgtPHhPNA3J6PAow+PDYLcynlnbYCNcJecAgkf
	C9bpRnS1TLo8U2dmFqWrzVPjVsynZ0SBY4m4LtFShohXOFDQ9qL43CmmodUeVzVNn2Qzg8IoDqB
	7V6jHl4CplntcpgZXSfB/535rPXnXqQVmSJZrpFVqdXyZ8NY0BMhLhduzxihqlqnvzH9dBmb2vZ
	zRIR3S4JBGWQJ3xIr8oXscbKGj61ZGYvQXRbejmlqeesxTzluFZ05t6Vvy+nWtvjzxVVwIcZEzZ
	TWP1JW5jCllDX+KFlmfjxh9nY78vB67GjOq7gSl/w+YzEChP5QfYIzh2mMnXXftJz2YAS/MRODi
	XEfMiigDUJzkRxoLyO+H/TdqAycmA4veSEQqVbLZ3CEpZA7VBfxosQCSKQXxoqqIsQ+hhBXCgGi
	6z9KHGkJ3pZpwxjpXzqoQxMU+6CTDgVV/G8JLMirjTsnGhwQvCfnfy5B5n0750z8P293ONk2XMs
	DhFl7QcWqo/ZEkg++ungg7+dYC200LbCYku0bvWpRs4YyZOYJErJkHKXt1fQRqJBCluhgUJ++Oc
	o2W+U
X-Received: by 2002:a5d:5f52:0:b0:4f1:5645:637 with SMTP id ffacd0b85a97d-4f156450750mr1172053f8f.5.1798136265100;
        Thu, 24 Dec 2026 10:17:45 -0800 (PST)
Received: from [10.10.100.5] (adsl-36.79.107.38.tellas.gr. [79.107.38.36])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm34217300f8f.58.2026.12.24.10.17.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 10:17:44 -0800 (PST)
Message-ID: <f4795b15-8e8b-4b5e-8bef-49ebe4029da9@tasoulas.net>
Date: Thu, 24 Dec 2026 20:17:43 +0200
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
Subject: Re: [PATCH 2/3] RDMA/rxe: Return -EFAULT for an invalid MR lookup in
 copy_data()
To: sashiko-reviews@lists.linux.dev, linux-rdma@vger.kernel.org
References: <20261219190033.1659786-1-vangelis@tasoulas.net>
 <20261219190033.1659786-3-vangelis@tasoulas.net>
 <sashiko-outbox-279778@kernel.org>
Content-Language: en-US
From: Vangelis Tasoulas <vangelis@tasoulas.net>
In-Reply-To: <sashiko-outbox-279778@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Addressed with a changelog in v2: 
https://lore.kernel.org/linux-rdma/20261224-b4-rxe-send-queue-errors-v2-2-1f7e227d54ba@tasoulas.net/

On 12/19/26 21:09, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] RDMA/rxe: missing Fixes trailer for commit c1a411268a4b
> --
> 
> commit 4f784d88b787a2594a974f67d7dcb09ae617e2ce
> Author: Vangelis Tasoulas <vangelis@tasoulas.net>
> 
>> RDMA/rxe: Return -EFAULT for an invalid MR lookup in copy_data()
>>
>> An lkey that does not reference a memory region valid for the
>> operation is a Local Protection Error (IBTA spec 11.6.2), and
>> must be completed with IB_WC_LOC_PROT_ERR. rxe_requester()
>> already handles this by expecting finish_packet() to return
>> -EFAULT, but copy_data() returns -EINVAL for an invalid MR
>> lookup. This sets the WQE error status to IB_WC_LOC_QP_OP_ERR
>> instead of the expected IB_WC_LOC_PROT_ERR.
>>
>> Signed-off-by: Vangelis Tasoulas <vangelis@tasoulas.net>
> 
> [Severity: Low]
> This fixes a regression introduced when rxe_requester() started mapping
> only -EFAULT from finish_packet() to IB_WC_LOC_PROT_ERR without updating
> copy_data().  Should this include:
> 
>    Fixes: c1a411268a4b ("RDMA/rxe: Move local ops to subroutine")
> 

