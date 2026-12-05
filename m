Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796458815;
	b=VA6SEzl9Ey2XJtcaRTRQ5JfVnTcAeBDxOQAd3jhCl+oO21VPj5U9VEkY7B9AyOn2WA3n
	 G4q6/ODeqvJ9jcsI988aoU5+bdbhCEgsRR/zRCDVNsqijewD8iTKr8BE757AlC8T5c+w1
	 cUQ8IG7srRmKadVEoHA6lWIkdySBi+hpfREnm6v9yIScMr4suF1HXCB/QiFHZHq9mh/ww
	 r3CdSfj3LIWLRnpSiC8od96oO42BLXR2OPnNu9M2jR4jijo0UrpG2CJOwk3HWdcpUU7OO
	 WF+HDr9KlD7Sb6uUf0F4mVnhLo/CmVOqlwFmkGSKIJIHQWHtKmAjGPObjm8mcdgH/7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aWBWbFkBCy/g6CBbiujTAQ8f893rVYorypRQE3PR4XY=;
	b=yBX2FAQYgZ5yuAHkSrJKK9AdvbchBYtLs0frU+GD+vJGJ8urahhjrNeSoWlkVgVcispf
	 X2q6ThFcE7/BbqgH23GpEsw8ssAvLJxNVhD+5Ws5pj8MWQJ7bgqwnzYGI4ZlOUdCZz1zy
	 TuVjLz6hKX7/9h4WhWRxx2wIOLweuD7E3Wi6GS3lH9NaJnKmuCWuVfKLW3JVyPdzAP56f
	 v9Y6zBnn77hlNt9f5/kTUXJHtfSoga97gcQBckbnaocg0Usqw2gUuOLnoUWUEclRQAXV/
	 u5ED5e+i4HhyGwPPQgzRrvjoX6+Uj3UNjJfSfFUilEiAjxkLUk1wfuqb17Fnz4AL78A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SNpl8FEr;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C973606A334
	for <sashiko-reviews@lists.linux.dev>; Sat,  5 Dec 2026 08:20:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C973606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SNpl8FEr
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386c71feeeaso2193406eec.0
        for <sashiko-reviews@lists.linux.dev>; Sat, 05 Dec 2026 00:20:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796458814; x=1797063614; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aWBWbFkBCy/g6CBbiujTAQ8f893rVYorypRQE3PR4XY=;
        b=SNpl8FEry+HseE2dXwOeMMBH0OfV8tkfAI2geUG45s+gKEvtyRIJws40RAg8y4MS3g
         yfveTwY1kfo7jVNB8h66lXueChjLPybotoHQAxr1IYJMXBj+6ZZoKbbMjEYItJJV0Ueo
         JuL1qnj7ghzH5S5H56r4t5WMaIP2bJGSznxdozgz4b8UYVXhu6/wZinbv3OfNHvlMGAC
         3N4qs5I3Z3jrzxAxfCGnsfZN2DbXOY3RMYb8FG/Hgk/M3I/vzeX+eY6k5//7Sgb9axS4
         ftsWOuondL3Nu7P26T4EgGkXBbwyEm9atzxS8tYTySjXkbbx4HPnAD33tGtDLy6lhkLv
         AYcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796458814; x=1797063614;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aWBWbFkBCy/g6CBbiujTAQ8f893rVYorypRQE3PR4XY=;
        b=bBuSy/yUopMvLOhUJmWtakoj0oBFt8E8IzKpDGTlyW7il23uY/7H/QgtngwqZHtGUJ
         WmkZ3KIAaT22MHt06w9J5dkQAtmNHdqA4D4kdy4La3Gis8bgepLbanb9+CMcsG5K8GhB
         gt7fZi6QT8N3g8pENB33AtlFH7hC88tOeC6hY56JuixQmmeEBHnrjrxTV+beiKuX1huM
         EntTnyx6QzjZqw/fCTiKkRnpJvm/jSphd+dX55ffp73ArnrY8d0wJQDk2/U5Dxp94dyG
         231u+kF2OWnr/j+bY09zs/n0g2dVtIXTPH2LMUk6k2AOPeB3hHWphYXP4J8ylW8IHLGh
         HhvA==
X-Gm-Message-State: AB4q+uHXztMwQGR82rqaQQlx+Cl7p0P8nbNKvM0fCeW+bedvJQF+No7v
	HAf/0girrSn5rMf/FmZxXBxsB3WE9Ejyiz8wh1cFjcYysjnj1MjfaNpPZt5NOQ0e
X-Gm-Gg: AZFdTZctGe1jXOoNMInYUBfaUBWloFygX7OwSIYNdgHPnrhAcDmePx6Fup3KowbGn81
	mdGiwn7PYN8C4rLA9J3bldr1+mQsay57PANUKMHg2ePBUzoioF20MOdcmrU9Fq9hluxH+Tq4rKM
	Cg8Fmt1YTbrH/icFf3y+RlKKofRf7R6l6tVRCtsd2p9CxoVZKjglJxdDfD7We9EbnhMCBLYNrUZ
	11gIb9ULJwL2y7O1yg+B4/SlWuPQl9AB/7aSbaSitdf/N91dd7Rr6DaFuzoR5uUY8GRaIHnhDIq
	laoqGpD5s27EZffYNIuOadm4E5Bn5KUhC6bU3w0H+644Eji43VYARIGgENVJuBH8oF/KbV+KQ5b
	LvFA88h1oXZAQfEIzjKgGLrHo0apZZqHniP1W0SfQDZMUUo9pxilr5963T9d6FNXBvg4PeFBe0b
	+9hx0/M82lOs474vi3nhWB33U8TWoLflOwCcYNKO50o1ogq0mZxz/mLEBh+pjzRhr2Za6zKOv4u
	QLyqfx6b5bwDyBBuB9bmAa6MA3dorqYRk6Bp0a2eogtGj/3nzCpw+4gRY1Q4Q1wF7wOMxOahWxE
	bMA1zbNDBHNmcl+AzKeu7GVKZQyqOSBLBICc22r+52SmMB8AZl/eL0MEM8TbqL50Rig=
X-Received: by 2002:a05:7300:f797:b0:376:b957:c08 with SMTP id 5a478bee46e88-387521559d6mr4337074eec.9.1796458814176;
        Sat, 05 Dec 2026 00:20:14 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm17556621eec.19.2026.12.05.00.20.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:20:13 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: "Martin K. Petersen" <mkp@kernel.org>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/9] scsi: pmcraid: Take host_lock around scsi_report_bus_reset()
Date: Sat,  5 Dec 2026 00:20:02 -0800
Message-Id: <20261205082002.2596378-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <sashiko-outbox-251140@kernel.org>
References: <20261205063229.2518424-1-praneethb2002@gmail.com> <20261205063229.2518424-4-praneethb2002@gmail.com> <sashiko-outbox-251140@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sat, 05 Dec 2026 06:43:45 +0000, sashiko-bot@kernel.org wrote:
>> Add spin_lock_irqsave()/spin_unlock_irqrestore() around
>> scsi_report_bus_reset() in both pmcraid_handle_error_log() and
>> pmcraid_error_handler(). The other callers of scsi_report_bus_reset()
>> in this driver already hold host_lock and are unchanged.
>
> [Severity: Low]
> Are there any other callers of scsi_report_bus_reset() in this driver?
>
> pmcraid_handle_error_log() and pmcraid_error_handler() appear to be the only
> two call sites in drivers/scsi/pmcraid.c; the only other mention is a comment
> in pmcraid_ioa_reset().

Right, these are the only two callers. The last sentence of that
paragraph is wrong and should go. The code change is not affected.
Both call sites run from the completion tasklet, which calls cmd_done
without host_lock for these commands, so taking the lock there does not
nest.

I will fix the changelog in v2. I will wait a few days for other
comments on the series first.
