Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797659533;
	b=DOT1WJpIctkc6W9cVwsx+RthgBExscI+Pg+GNXxmx3hrrJLFYH1329NbwRjCTSkSndmn
	 s82VXtSERKfqaSKDWiHmr4VRrPEsARzlPo4xeug9sn2Uw5PkNmUpsZOglxACjMc7H/cpK
	 DnD+V1VZ4rKWaQacSdG99jVCyKow+U7vdKaGPIa5zsPmTcZzFg7HELSiUeDgKNYQy+aHX
	 2brFussQr5wiluXa99yxnvEnDWroFMraIX3UMUGm0MUi55SSNn9R2H3zK3eRFVfvzvyrY
	 d/fx4FDGGlyChv82Q66HxU08myfM9VUxhyGMBGe96RhwoUzEddK44wc5OaaHdfL4Dfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797659533;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gmail-Original-Message-ID:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=UM7fXRN8CreZdQpuoJUKM+BP+BtqYFAmjUx5rFCnGGI=;
	b=b0DBj4dbNccL7U2e9M90WYrZTiWEoTKshLrCmDS2I95Syq3w77MHqesHm5sonkkweR4Z
	 64ZK8N4WV9jR5LAHE0BavAYAJiDYiawMgZsjiN5Ib+WqaI3aCBfmkvrpXa3taHW6sHS2Q
	 0EtF4QcAmUGX7CvffToBsjm1Mcz3HPC/shRf6wBDYImeQAkwx29TkcudW1l+PurALp5QV
	 sqSrHPaudNmKMDjrpYEaJwDV0qdJLgiLITWeM09M9OkXEN8RrTxgTrv8yBVtrgfsMibFm
	 BFqk8V5ifjowMo5bQMjT1kIQYXidkFIoo9oYL1HDbSaG1SZ61j7nE0Iui21Rk1x/AXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=7xz.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDB44606A32D
	for <sashiko-reviews@lists.linux.dev>; Sat, 19 Dec 2026 05:52:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDB44606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=7xz.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-680c0245f7eso1890786d50.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 21:52:12 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797659532; x=1798264332;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UM7fXRN8CreZdQpuoJUKM+BP+BtqYFAmjUx5rFCnGGI=;
        b=UVMUM/MTKOhpFiNXVddrwXD7+tKs2rOOdkDEESlG+g5RtX67KIq3lQ8rvlEq2k3ZHL
         mskwMZkD0+uaWwc/fpwFBUhzYqIKn60GU/asuO2eLwe4cUwLGo4tm7LnAbovKi3y6h26
         +EO1UBH5F4+ZTehMTLArKvi2nXaCJ02Ffbn/7K2N71ZCDAnBiatLla3/S/1q9HdyEqEY
         xrL/jCtcdUkzx43uG1ixUKQIUM+Vh31wjO7oC2BQ0tW02WMGgsYCdbdsg9/sNSNR7NCT
         Yy7ZMQS9G/ZJNwiED+ULFJJnpu9Ec6q8pcXvBwtBWkWvtU34MsvkHKlltVLOGKP6kIwI
         vJ4w==
X-Gm-Message-State: AB4q+uFrVt0HcAtmzqh73wC3+H0lJj29dYHxV5/CXVcepMIFDZLiQqlT
	FPkgDKFiztx1Oi+iJ6rGEAkBBBclCYtdxgKkVPf9+MO2vv5bw22QSUpSFxP9zwaBFQdAOPRY
X-Gm-Gg: AZFdTZdrDI8oXaVBZ60f9OKgfuM5+IifDLbJCMY9QQDGUkslg8jxZqZ0ygSPUGwmKtP
	t2+QR1Di3vP1KzNnxTCgaUuXfAMN94LzXgaUL/g8OBDtrWR0rISlsp2r/ClwgUqEqHJyZXqm7tA
	5QCe9D7bse581Ot+sdXuYI6sB1iJ7NDqD8mVIm6XK3gb9Rtiy26VKAmURC67mIlVP33rCE+VcLM
	5RLvxW93aFFEOdupzqcCbF56x03CK2w0dqw4kwzxxlE7FiWaN45DxKtbv+nhDTC5yFe9DJNOJ6h
	dXatlQ44KFbotfZrtu2L/8L7Upyqh6UFSxKN3d4dXUoXVirZRx35pi8GfUz7LwCyUDR+Pj54qu4
	px/6jFQqETSaSOXsbztFXi8EnubJ5TtR1m/2hf6mEj4uSq/dX1Q3V68Dj5xGg4QgLMUcQRA+xSU
	Zvlj4wmA9ogjbldIGPCorjqSKgdwzqqebe8TNaHzTBzOrUy3ORUCCDbqpkDiMkf4S4+hsEtFXLi
	5n6HpumBmosE8vBRJubv6MErlFaoiIhJGpgyA8MLlmFGMlt/Kv/8FiQA+ubf2hxyVbk5O56E7g2
	G0lx8TFu4nrdXLNwbJGjUqMcgoeaYnkEK4gFoCQklBiigWZNML9lmpAhJzke92r02Ddaxwulr9I
	q3H1Cjz6DsJE9/cTslBvfdM+QZTK/Sh0=
X-Received: by 2002:a05:690e:4181:b0:67b:e544:7adf with SMTP id 956f58d0204a3-681da7b1f07mr142474d50.104.1797659531971;
        Fri, 18 Dec 2026 21:52:11 -0800 (PST)
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com. [74.125.224.43])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94d680dsm285647d50.15.2026.12.18.21.52.11
        for <sashiko-reviews@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 21:52:11 -0800 (PST)
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-681d53ff8f8so378836d50.3
        for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 21:52:11 -0800 (PST)
X-Received: by 2002:a05:690e:80c:10b0:67d:afea:eaf1 with SMTP id
 956f58d0204a3-681da7625ffmr96844d50.49.1797659531418; Fri, 18 Dec 2026
 21:52:11 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261219-nvmet-io-connect-fix-v2-1-bb5736bd1105@7xz.dev> <sashiko-outbox-279044@kernel.org>
In-Reply-To: <sashiko-outbox-279044@kernel.org>
From: Sihyeon Park <me@7xz.dev>
Date: Sat, 19 Dec 2026 14:51:59 +0900
X-Gmail-Original-Message-ID: <CAD6jxUc1hjMv4pxo1MjtF7nY-rnJ0ia4k=oCp+AwyrS5RecWDg@mail.gmail.com>
X-Gm-Features: Aa3M54qxkV65SVH-VqlDWgSYzYhgGtb6HGxPTzKmB_osPMjeLh2OCm1HYdIn74Y
Message-ID: <CAD6jxUc1hjMv4pxo1MjtF7nY-rnJ0ia4k=oCp+AwyrS5RecWDg@mail.gmail.com>
Subject: Re: [PATCH v2] nvmet: tie I/O queues to the admin queue's authentication
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

> - [Critical] nvmet: UAF and heap overflow on shared ctrl auth state
>   across queues
> - [Medium] nvmet: nvmet_alloc_ctrl() publishes controller before
>   nvmet_setup_auth()

Thanks. Both look right.

The Medium one comes with this patch, since I/O queues now look at
ctrl->host_key. The next version will run nvmet_setup_auth() before
the controller is added to subsys->ctrls.

The Critical one is not new: AUTH_Send and AUTH_Receive are already
accepted on I/O queues today. It is covered by Lee Seong Hyeon's
series "nvmet-auth: fix use-after-free and out-of-bounds read across
queues":
https://lore.kernel.org/linux-nvme/20261213013009.244493-1-ihopenre@gmail.com/
Hannes asked to re-evaluate it on top of the 'struct key' rework.
Since this patch makes I/O queue authentication the normal path
again, the next version will wait for that.
