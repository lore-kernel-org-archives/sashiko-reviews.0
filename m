Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531436;
	b=3h9F9obL3BNTeS3teWxfaES+IfPH+9mkBxq+aeGYEp//f+EjOToyU1hTatQzAQkJ7evj
	 XnrLwIm1xNrT63TYWJLtmyYLIWU4fEPUtXrg1nY+drRz9Obr+Zk9urQIqR0SGjxmZPLNc
	 V0m3YnyZEx4x0zC3ZkpYeQGYGIB1ZBwXVmkFCDkzc21wibfZWqmpvSLW6gWAmED610qWT
	 L5rc8SI8WPq4jQTR9SxjX4VSJsMl9KZ3RA8z/lyeoBds7xXX53LRTozMjMOmCCC92IfDr
	 /7MuhdxLKFB/XBSf5Y/n62I2Hyh3UMiBNimn2jU2bjH9415nmPEefRNj5WpmZTrFwtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=2ilzhr4IqZVWBEW1sJB/Azthdg6RiTAXloRVFRKeMI0=;
	b=1YKoTnvVcHraaqVA0+u9WdIRCgMmx0lDraBSRz7K3XZwzNpq5xZZRksaUEjotfhhj7rK
	 cF5kLA5v+z8goFPLJlm+hgscfoPAkhcJjnDgiMnV76daal5+dVzlHSZiPVXC3p/19SeGS
	 vDiq5N+gtUIKhQaEf0Gzmp1Sdjf4ICIcvdMKUid7kpstnf0X4aNgX7qQBh2me5hAGiwpt
	 dNPzlEepZ8RGF3baHKRhoUC15VmRWsoW2eLvECROkVsWTN021yoQZaafbvrbwf6aLwfwI
	 6U5+13klXmHtary1ijYayBBecATnb6I3ImISNOMmxoaqe3sbSpcyUMaiaK7YR9WdPbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k4A8hy5F;
	arc=none smtp.remote-ip=74.125.230.203
Received: from mail-qk2-f11.google.com (mail-qk2-f11.google.com [74.125.230.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2CC1606A329
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 18:17:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2CC1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k4A8hy5F
Received: by mail-qk2-f11.google.com with SMTP id d75a77b69052e-5364605e711so3004481cf.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 10:17:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531435; x=1798136235; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2ilzhr4IqZVWBEW1sJB/Azthdg6RiTAXloRVFRKeMI0=;
        b=k4A8hy5FOLESMgGNVbusa4Ybe5DuNELh+/lsEYwOnm9cMmrH6Fsev4+I6O6TiB7Ig7
         k0E72u+scTxIjILP7SQ3ZRJI3aDleEQT1XL8zEprYZhQKibLxtfqLTruwxjnuUA2cCn5
         GH5INp1uGQhMe4oTJlubHyAq+Ri3ilR4ujsrPuFdPnP9NwOlMwIiQ1a8eFLPjXU6FnLb
         V7cemreHR6oNvxBavtrRQRf1xylT6whrlERmzUsTp5K0lViCjL9ms8VXHokP1NzVwDgT
         XbFThN6vt5+uuCOnRWomQpykXS/Rg4lRJnenCk4vFcVanhigGuUTJ6IySQxoxKSFO0lc
         gEvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531435; x=1798136235;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2ilzhr4IqZVWBEW1sJB/Azthdg6RiTAXloRVFRKeMI0=;
        b=v2D8YHI8VU9DFgPn1VK+BQjrrx5xTcm9Nxw3ynX9jZHEP3/5Sls0K7UcA/+Lb3M+RD
         I83gBKPFh2O0EdMvrpH9WccAlqbcNJi2R70mFSYy95bWBdJ6d2Lj6UpC+BJUUrxFjJNZ
         6p1RtZVKYdduWGSfVXKq2mDxcu0KIPQYzZsjJYyzDRGk/PChGx3adw1iqnOEwSXYVmcJ
         kRBRxMGBNFeI+us2rTwkbWREnqEBGu47b3OP/pywoxWFIBDXuMGkqJHgA3ItooV0d3tX
         udjoFrnIwgHJFoLX6QMU38n2CGXE3Ey+9QoJYitVTTbZth+YKaXkEImCpI9ZDc9GfX7L
         4r5Q==
X-Gm-Message-State: AB4q+uHheMe4+S+PiBuphR+F6s80KrX5z1rjjypLjAlBT71Sr13LRyZa
	vpP+ZTmVoFOBILAlG+dF/ixGFePfVgMx91kUnynOk/fjeOk37/xDNEr1aZRMf8JIicA=
X-Gm-Gg: AZFdTZd91ZSURhc1lJEXQxSZwJqu1zv2uGdm1epFihzj0T1QaAR6r0ZXr+RxcPLreq8
	wvbjYCNWPBiopSP78v5PrRmpLp3zXXkI/AoisL1aucbF6YS51wHxoyV8J5Ibhg/bJyznNbYmtB7
	u35fTogILFHJFwt19dnemic09rYGKQfy+aWmtS87ZJep9ZzNCBfniE6BL7KCqtQu0JlQgCtGAMi
	26gWhdLe0J7vhhvupxSOMzDpTEeQ3xVzx0k4YnkM5Bx97tC2Gh+hZ2lCC0l12GTnuvDMNU0Ifb0
	k21zCe4L2hFgp/l7fwo5H5p242fd1hLuzS8BERhyOalUq4Q2Qcwugep9Ow/L4ejKfsOIMwQei83
	GvCYLD534qjun1HJka45XtFbhJXhJtQLSy8WUg471qR/HeMB2YsWs7cC2v6JHVwlmwjwOn71+ab
	Mm6GKUFTxKcpDVcTumj+tl6u/yJZqCVFhc6XsIFbYKct+MYf8NV8L3gdAIbTOvV4/aF5wW0lV2l
	1IxaBB9YL5CcD0xuIyA6X4wYU+yRheVB+HNtjWVEGe+q3w00A4UbrLcU8Iy/kjheakKyERoWNTQ
	VSH6id0CkjxfhtHXXrvGsDH8Ewx+8jdLXbhVZE6vzXIPLNbVFwSQ0ay/PLq2evZxsl7MHxIGo0q
	cYps57PtU6IcX5aL1r3L5ZinI/4bAwA8cI45ftkUjlftUPmvN1eQElbx7MA==
X-Received: by 2002:ac8:5d52:0:b0:55d:b673:cbbb with SMTP id d75a77b69052e-56050aef1e9mr43390761cf.54.1797531434675;
        Thu, 17 Dec 2026 10:17:14 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:47::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0b1e3fsm50199041cf.20.2026.12.17.10.17.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:17:14 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next v1 01/36] bpf: Allow the atomic exchange instruction on kptr fields
Date: Thu, 17 Dec 2026 19:17:13 +0100
Message-ID: <20261217181713.4065116-3-memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <sashiko-outbox-275770@kernel.org>
References: <cover.1797527075.git.memxor@gmail.com> <0da9d8cf37b6a7b18b6836bfd5936ccefd08273c.1797527075.git.memxor@gmail.com> <sashiko-outbox-275770@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu Dec 17, 2026 at 6:29 PM CET, sashiko-bot wrote:
> [...]
> Should bpf_pad_note_acquire() disable hidden slots for non-call instructions
> like bpf_pad_note_release() does, or should check_atomic_rmw() reject mixing
> kptr and scalar accesses at the same instruction?

This is a real bug. With a plain u64 at the destination on one path and
a kptr field on another, the store after the instruction puts the u64 in
the hidden slot, and a landing pad passes it to the release kfunc. It
reproduces: with a non-canonical value in the u64, the kernel faults in
put_task_struct_rcu_user().

In v2 bpf_pad_note_acquire() gives the function no hidden slots when the
instruction that acquires is not a call, as it does for
bpf_map_lookup_elem(): the instruction acquires only where it accesses a
kptr field, but the store that fills the slot runs on every path. A new
test, task_kfunc_xchg_insn_kptr_or_u64, covers it.

> [...]
